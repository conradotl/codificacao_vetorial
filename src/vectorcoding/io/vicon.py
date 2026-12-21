"""Parse text exports from Vicon into JSON-compatible Python dictionaries."""

import csv
import io
import math
import json
import pandas as pd
from pathlib import Path


SECTIONS = {
    "Events": "events",
    "Model Outputs": "model_outputs",
    "Trajectories": "trajectories",
}

EVENT_FIELDS = {
    "Subject": "subject",
    "Context": "context",
    "Name": "name",
    "Time (s)": "time_s",
    "Description": "description",
}


def _number(value):
    """Represent empty or NaN values as JSON null, not NaN."""
    if not value or value.lower() == "nan":
        return None
    number = float(value)
    if not math.isfinite(number):
        raise ValueError(f"Non-finite numeric value: {value!r}")
    return number


def _rows(block):
    """Split a section into its sampling rate and table."""
    if len(block) < 3 or len(block[1]) != 1:
        raise ValueError("Missing sample rate or header")
    rate = float(block[1][0])
    if not math.isfinite(rate) or rate <= 0:
        raise ValueError("Sample rate must be finite and positive")
    return rate, block[2:]


def _fit_row(row, width):
    """Accept extra empty trailing columns; reject misaligned rows."""
    if len(row) < width or any(row[width:]):
        raise ValueError(f"Expected {width} columns, found {len(row)}")
    return row[:width]


def _events(block):
    rate, rows = _rows(block)
    header = rows[0]
    while header and not header[-1]:
        header.pop()
    if len(header) != len(EVENT_FIELDS) or set(header) != set(EVENT_FIELDS):
        raise ValueError(f"Unsupported event header: {header!r}")

    records = []
    for row in rows[1:]:
        row = _fit_row(row, len(header))
        records.append({
            EVENT_FIELDS[key]: _number(value) if key == "Time (s)" else value or None
            for key, value in zip(header, row)
        })
    return {"sample_rate_hz": rate, "records": records}


def _signals(block):
    rate, rows = _rows(block)
    if len(rows) < 3:
        raise ValueError("Missing channel names, components or units")

    names, components, units = rows[:3]
    while components and not components[-1]:
        components.pop()
    if components[:2] != ["Frame", "Sub Frame"] or len(components) < 3:
        raise ValueError("Expected Frame and Sub Frame followed by signal components")
    width = len(components)
    names = _fit_row(names, width)
    units = _fit_row(units, width)

    channels = {}
    groups = []
    label = None
    for i in range(2, width):
        if names[i]:
            label = names[i]
            if label in channels:
                raise ValueError(f"Repeated channel name: {label!r}")
            channels[label] = {"components": [], "units": [], "values": []}
            groups.append((label, []))
        if label is None or not components[i]:
            raise ValueError(f"Missing channel or component at column {i + 1}")
        if components[i] in channels[label]["components"]:
            raise ValueError(f"Repeated component for {label!r}: {components[i]!r}")
        channels[label]["components"].append(components[i])
        channels[label]["units"].append(units[i] or None)
        groups[-1][1].append(i)

    frames, sub_frames = [], []
    for row in rows[3:]:
        row = _fit_row(row, width)
        frames.append(int(row[0]))
        sub_frames.append(int(row[1]))
        for label, indices in groups:
            channels[label]["values"].append([_number(row[i]) for i in indices])

    return {
        "sample_rate_hz": rate,
        "frame": frames,
        "sub_frame": sub_frames,
        "channels": channels,
    }

def json_to_dataframes(data):
    if not isinstance(data, dict):
        with open(data, encoding='utf-8') as f:
            data = json.load(f)
    result = data.copy()
    # Eventos
    if 'events' in data:
        section = data['events']
        df = pd.DataFrame(section['records'])
        df.attrs['sample_rate_hz'] = section['sample_rate_hz']
        result['events'] = df
    # Dados cinemáticos
    for key in ('model_outputs', 'trajectories'):
        if key not in data:
            continue
        section = data[key]
        channels = section['channels']
        df = pd.concat({name: pd.DataFrame(channel['values'],columns=channel['components']) for name, channel in channels.items()}, axis=1)
        df.index = pd.MultiIndex.from_arrays([section['frame'], section['sub_frame']],names=['Frame', 'Sub Frame'])
        df.attrs['sample_rate_hz'] = section['sample_rate_hz']
        df.attrs['units'] = {name: dict(zip(channel['components'], channel['units'])) for name, channel in channels.items()}
        result[key] = df
    return result

def parse_vicon(file, *, delimiter=None, encoding="utf-8-sig"):
    """Read a Vicon tab-separated TXT or comma-separated CSV export.

    Supports Events, Model Outputs and Trajectories with the observed
    three-row signal header. Sections may be absent or reordered.
    A section with another layout raises ValueError.

    Returns a dictionary serializable with json.dumps(..., allow_nan=False).
    Original frame numbers, channel names, components and units are kept.
    Numeric values are not filtered, interpolated or converted.
    """
    path = Path(file)
    content = path.read_text(encoding=encoding)

    if delimiter is None:
        header = next(
            (line for line in content.splitlines()
             if line.startswith(("Subject", "Frame"))),
            "",
        )
        delimiter = "\t" if "\t" in header else ","

    blocks = []
    block = []
    for row in csv.reader(io.StringIO(content), delimiter=delimiter):
        row = [cell.strip() for cell in row]
        if any(row):
            block.append(row)
        elif block:
            blocks.append(block)
            block = []
    if block:
        blocks.append(block)

    if not blocks:
        raise ValueError("Empty Vicon file")

    result = {"source": path.name}
    for block in blocks:
        title = block[0][0]
        if len(block[0]) != 1 or title not in SECTIONS:
            raise ValueError(f"Unsupported Vicon section: {title!r}")
        key = SECTIONS[title]
        if key in result:
            raise ValueError(f"Repeated Vicon section: {title!r}")
        try:
            result[key] = _events(block) if key == "events" else _signals(block)
        except ValueError as exc:
            raise ValueError(f"{title}: {exc}") from exc

    return json_to_dataframes(result)
