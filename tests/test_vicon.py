import csv
import io
import json
import tempfile
import unittest
from pathlib import Path

from vectorcoding import parse_vicon


ROWS = [
    ["Events"], ["200"],
    ["Subject", "Context", "Name", "Time (s)", "Description"],
    ["", "Left", "Foot Strike", "2.485", "heel, ground"],
    ["", "Right", "Foot Strike", "3.2", ""],
    [],
    ["Model Outputs"], ["200"],
    ["", "", "Person:LHipAngles", "", "", ""],
    ["Frame", "Sub Frame", "X", "Y", "Z"],
    ["", "", "deg", "deg", "deg"],
    ["400", "0", "1.5", "2", "3"],
    ["401", "0", "4", "NaN", ""],
    [],
    ["Trajectories"], ["100"],
    ["", "", "Person:LHEE", "", ""],
    ["Frame", "Sub Frame", "X", "Y", "Z"],
    ["", "", "mm", "mm", "mm"],
    ["400", "0", "10", "20", "30"],
]


class TestVicon(unittest.TestCase):
    def setUp(self):
        self.tempdir = tempfile.TemporaryDirectory()
        self.addCleanup(self.tempdir.cleanup)
        self.path = Path(self.tempdir.name) / "test.txt"

    def write_fixture(self, rows, delimiter):
        buffer = io.StringIO(newline="")
        csv.writer(buffer, delimiter=delimiter).writerows(rows)
        self.path.write_text(buffer.getvalue(), encoding="utf-8-sig")
        return self.path

    def test_parse_vicon(self):
        for delimiter in ["\t", ","]:
            with self.subTest(delimiter=delimiter):
                data = parse_vicon(self.write_fixture(ROWS, delimiter))
                self.assertEqual(len(data["events"]["records"]), 2)
                self.assertEqual(data["events"]["records"][0]["description"], "heel, ground")
                self.assertEqual(data["events"]["records"][0]["time_s"], 2.485)
                self.assertIsNone(data["events"]["records"][0]["subject"])
                model = data["model_outputs"]
                self.assertEqual(model["frame"], [400, 401])
                self.assertEqual(model["sub_frame"], [0, 0])
                self.assertEqual(model["sample_rate_hz"], 200)
                angle = model["channels"]["Person:LHipAngles"]
                self.assertEqual(angle["components"], ["X", "Y", "Z"])
                self.assertEqual(angle["units"], ["deg"] * 3)
                self.assertEqual(angle["values"], [[1.5, 2, 3], [4, None, None]])
                self.assertEqual(data["trajectories"]["sample_rate_hz"], 100)
                self.assertEqual(data["trajectories"]["channels"]["Person:LHEE"]["units"], ["mm"] * 3)
                self.assertEqual(json.loads(json.dumps(data, allow_nan=False)), data)

    def test_reject_malformed_numeric_row(self):
        rows = [row.copy() for row in ROWS]
        rows[-1] = rows[-1][:-1]
        with self.assertRaisesRegex(ValueError, "Trajectories: Expected"):
            parse_vicon(self.write_fixture(rows, "\t"))

    def test_unknown_section(self):
        with self.assertRaisesRegex(ValueError, "Unsupported Vicon section"):
            parse_vicon(self.write_fixture([["Devices"], ["100"]], "\t"))
