"""Reserved for visualization functions."""

import numpy as np
import plotly.graph_objects as go
from plotly.colors import qualitative
from plotly.subplots import make_subplots

# plotly figures to show markers trajectorie

def plot_trajectories(trajectories, fps, stride=8, size=4, markers=None):
    # trajectories: (n_frames, n_markers, 3)
    coords = np.asarray(trajectories)

    if markers is None:
        markers = np.arange(coords.shape[1]).astype(str)

    # Limites espaciais globais
    mins = np.nanmin(coords, axis=(0, 1))
    maxs = np.nanmax(coords, axis=(0, 1))

    # Define uma área de plotagem cúbica
    max_range = (maxs - mins).max()
    centers = (maxs + mins) / 2

    limits = np.column_stack([
        centers - max_range / 2,
        centers + max_range / 2
    ])

    # Subamostragem para animação
    coords = coords[::stride]
    duration = 1000 * stride / fps

    # Figura inicial
    fig = go.Figure(
        data=[go.Scatter3d(
            x=coords[0, :, 0],
            y=coords[0, :, 1],
            z=coords[0, :, 2],
            mode='markers',
            marker=dict(
                color='black',
                opacity=0.3,
                size=size
            ),
            text=markers,
            hoverinfo='text',
            showlegend=False
        )]
    )

    # Frames da animação
    fig.frames = [
        go.Frame(
            data=[go.Scatter3d(
                x=frame[:, 0],
                y=frame[:, 1],
                z=frame[:, 2]
            )],
            traces=[0],
            name=str(i)
        )
        for i, frame in enumerate(coords)
    ]

    # Layout
    fig.update_layout(
        template='plotly_white',
        scene=dict(
            xaxis=dict(range=limits[0], autorange=False),
            yaxis=dict(range=limits[1], autorange=False),
            zaxis=dict(range=limits[2], autorange=False),
            aspectmode='cube',
            uirevision=True,
            camera=dict(
                eye=dict(x=1.5, y=1.5, z=1.5),
                up=dict(x=0, y=0, z=1),
                projection=dict(type='orthographic')
            )
        ),
        margin=dict(l=0, r=0, t=0, b=0),
        updatemenus=[dict(
            type='buttons',
            direction='right',
            x=0.5,
            y=0,
            xanchor='center',
            yanchor='bottom',
            showactive=False,
            buttons=[
                dict(
                    label='▶',
                    method='animate',
                    args=[None, dict(
                        frame=dict(duration=duration, redraw=True),
                        transition=dict(duration=0),
                        fromcurrent=True,
                        mode='immediate'
                    )]
                ),
                dict(
                    label='⏸',
                    method='animate',
                    args=[[None], dict(
                        frame=dict(duration=0, redraw=True),
                        transition=dict(duration=0),
                        mode='immediate'
                    )]
                )
            ]
        )]
    )

    return fig

# Plotly figures for individual vector coding analyses

def _color(i):
    return qualitative.Plotly[i % len(qualitative.Plotly)]


def _style(fig, x_label, y_label, height=460):
    fig.update_layout(
        template="plotly_white",
        height=height,
        margin=dict(l=65, r=25, t=25, b=60),
        xaxis_title=x_label,
        yaxis_title=y_label,
        legend=dict(title_text="", groupclick="togglegroup"),
        hoverlabel=dict(namelength=-1),
    )
    return fig


def _limits(a):
    finite = a[np.isfinite(a)]
    if finite.size == 0:
        raise ValueError("Os dados não contêm valores finitos.")
    lo, hi = finite.min(), finite.max()
    pad = max(float(hi - lo) * 0.05, 0.5)
    return [float(lo - pad), float(hi + pad)]


def _cycles(a, name):
    a = np.asarray(a, dtype=float)
    if a.ndim != 2 or min(a.shape) < 1:
        raise ValueError(f"{name} deve ter shape (n_cycles, n_samples).")
    return a


def plot_angle_angle(
    x_norm, y_norm, x_label="Proximal angle", y_label="Distal angle",
    *, animated=True, sample=0, interval=50, showlegend=True
):
    """Diagrama ângulo–ângulo por ciclo, com marcadores sincronizados.

    Entrada: dois arrays (n_cycles, n_samples).
    animated=False retorna uma figura sem frames, adequada para FigureWidget;
    sample seleciona a posição dos marcadores nesse caso.
    """
    x = _cycles(x_norm, "x_norm")
    y = _cycles(y_norm, "y_norm")
    if x.shape != y.shape or x.shape[1] < 2:
        raise ValueError("Os arrays devem ter shapes idênticos e 2+ amostras.")
    if not isinstance(sample, (int, np.integer)) or not 0 <= sample < x.shape[1]:
        raise ValueError("sample deve ser um índice válido.")
    if interval <= 0:
        raise ValueError("interval deve ser positivo.")

    n_cycles, n_samples = x.shape
    phase = np.linspace(0, 100, n_samples)
    fig = go.Figure()

    for i in range(n_cycles):
        fig.add_trace(go.Scatter(
            x=x[i], y=y[i], mode="lines",
            name=f"Cycle {i + 1}", legendgroup=str(i),
            line=dict(color=_color(i), width=1.6),
            opacity=0.7, showlegend=showlegend, connectgaps=False,
            customdata=phase,
            hovertemplate=(
                "Cycle %{meta}<br>Cycle: %{customdata:.1f}%"
                "<br>x: %{x:.2f}<br>y: %{y:.2f}<extra></extra>"
            ),
            meta=i + 1,
        ))

    # A animação modifica apenas os marcadores, não as trajetórias.
    marker_indices = list(range(n_cycles, 2 * n_cycles))
    for i in range(n_cycles):
        fig.add_trace(go.Scatter(
            x=[x[i, sample]], y=[y[i, sample]], mode="markers",
            name=f"Cycle {i + 1}", legendgroup=str(i),
            marker=dict(color=_color(i), size=9,
                        line=dict(color="white", width=0.8)),
            customdata=[phase[sample]], meta=i + 1,
            showlegend=False,
            hovertemplate=(
                "Cycle %{meta}<br>Cycle: %{customdata:.1f}%"
                "<br>x: %{x:.2f}<br>y: %{y:.2f}<extra></extra>"
            ),
        ))

    _style(fig, f"{x_label}", f"{y_label}",
           height=580 if animated else 460)
    fig.update_xaxes(range=_limits(x), constrain="domain")
    fig.update_yaxes(
        range=_limits(y), scaleanchor="x", scaleratio=1, constrain="domain"
    )

    if animated:
        percentages = np.arange(0, 101, 10)
        frame_indices = np.rint(percentages * (n_samples - 1) / 100).astype(int)

        fig.frames = [
            go.Frame(
                name=str(j),
                data=[
                    go.Scatter(
                        x=[x[i, j]], y=[y[i, j]], customdata=[phase[j]]
                    )
                    for i in range(n_cycles)
                ],
                traces=marker_indices,
            )
            for j in range(n_samples)
        ]
        instant = dict(
            mode="immediate", frame=dict(duration=0, redraw=False),
            transition=dict(duration=0),
        )
        fig.update_layout(
            margin=dict(l=65, r=25, t=25, b=150),
            updatemenus=[dict(
                type="buttons", direction="left", showactive=False,
                x=0.5, xanchor="center", y=-0.17, yanchor="top",
                buttons=[
                    dict(label="▶", method="animate", args=[
                        None, dict(
                            frame=dict(duration=interval, redraw=False),
                            transition=dict(duration=0),
                            fromcurrent=True, mode="immediate"
                        )
                    ]),
                    dict(label="⏸", method="animate",
                         args=[[None], instant]),
                ],
            )],
            sliders=[dict(
                active=int(np.argmin(np.abs(frame_indices - sample))),
                x=0.1,
                len=0.8,
                y=-0.15,
                currentvalue=dict(prefix="Gait cycle: ", suffix="%"),
                steps=[
                    dict(
                        method="animate",
                        label=str(p),
                        args=[[str(j)], instant]
                    )
                    for p, j in zip(percentages, frame_indices)
                ]
            )],
        )

    return fig


def _interval_pct(n):
    # Os ângulos de acoplamento correspondem a intervalos entre amostras.
    return (np.arange(n) + 0.5) * 100 / n


def _circular_trace(t, a):
    """Interrompe apenas a linha visual ao cruzar 0°/360°."""
    a = np.asarray(a, dtype=float)
    idx = np.flatnonzero(np.abs(np.diff(a)) > 180) + 1
    return np.insert(t, idx, np.nan), np.insert(a, idx, np.nan)


def plot_coupling_angles(coupling, mean, *, showlegend=True):
    """Curvas de acoplamento (n_cycles, n_intervals) e média circular."""
    coupling = _cycles(coupling, "coupling")
    mean = np.asarray(mean, dtype=float)
    if mean.shape != (coupling.shape[1],):
        raise ValueError("mean deve ter um valor por intervalo.")
    phase = _interval_pct(coupling.shape[1])

    fig = go.Figure()
    for i, cycle in enumerate(coupling):
        t, a = _circular_trace(phase, cycle)
        fig.add_trace(go.Scatter(
            x=t, y=a, mode="lines", name=f"Cycle {i + 1}",
            line=dict(color=_color(i), width=1.3), opacity=0.35,
            connectgaps=False, showlegend=showlegend,
            hovertemplate="%{x:.1f}%: %{y:.1f}<extra>%{fullData.name}</extra>",
        ))

    t, a = _circular_trace(phase, mean)
    fig.add_trace(go.Scatter(
        x=t, y=a, mode="lines", name="Circular mean",
        line=dict(color="#181818", width=3), connectgaps=False,
        hovertemplate="%{x:.1f}%: %{y:.1f}<extra>Circular mean</extra>",
    ))

    _style(fig, "Cycle (%)", "Coupling angle (°)")
    fig.update_xaxes(range=[0, 100], dtick=20)
    fig.update_yaxes(range=[0, 360], dtick=90)

    colors = [
        "#60A5FA",  # Proximal
        "#34D399",  # In-phase
        "#FBBF24",  # Distal
        "#FB7185",  # Anti-phase
    ]

    labels = [
        "Proximal",
        "In-phase",
        "Distal",
        "Anti-phase"
    ]

    for i, center in enumerate(np.arange(0, 361, 45)):

        color = colors[i % 4]
        label = labels[i % 4]

        y0 = max(0, center - 22.5)
        y1 = min(360, center + 22.5)

        fig.add_hrect(
            y0=y0,
            y1=y1,
            fillcolor=color,
            opacity=0.15,
            layer="below",
            line_width=0,
            showlegend=False,
        )

        fig.add_annotation(
            x=0.98,
            y=(y0 + y1) / 2,
            xref="paper",
            yref="y",
            text=f"<b>{label}</b>",
            showarrow=False,
            xanchor="right",
            yanchor="middle",
            font=dict(color=color, size=11),
            opacity=0.95,
        )

    return fig


def plot_variability(variability):
    """Curva de variabilidade intraindividual (um valor por intervalo)."""
    var = np.asarray(variability, dtype=float)
    if var.ndim != 1 or var.size == 0:
        raise ValueError("variability deve ser um vetor unidimensional.")
    fig = go.Figure(go.Scatter(
        x=_interval_pct(var.size), y=var, mode="lines",
        line=dict(color="#181818", width=2.5), connectgaps=False,
        showlegend=False,
        hovertemplate="%{x:.1f}%: %{y:.2f}°<extra></extra>",
    ))
    _style(fig, "Gait cycle (%)", "Coordination variability (°)")
    fig.update_xaxes(range=[0, 100], dtick=20)
    fig.update_yaxes(rangemode="tozero")
    return fig


# pacote de funcoes para criar o dashboard em html
def _axis_ref(ref, axis):
    """Convert original Cartesian data/domain/paper references to a subplot."""
    if ref in ("paper", "x domain", "y domain", f"{axis[0]} domain"):
        return f"{axis} domain"
    if ref in ("x", "y", None):
        return axis
    return ref


def _copy_axis(fig, source, axis_name):
    # Preserve source formatting while retaining the new subplot geometry.
    source_axis = source.to_plotly_json()
    for key in ("domain", "anchor", "matches", "overlaying", "position"):
        source_axis.pop(key, None)
    fig.layout[axis_name].update(source_axis)


def _copy_shapes_and_annotations(fig, source, xref, yref):
    for shape in source.layout.shapes:
        s = shape.to_plotly_json()
        s["xref"] = _axis_ref(s.get("xref", "x"), xref)
        s["yref"] = _axis_ref(s.get("yref", "y"), yref)
        # Background bands remain non-toggleable.
        s["showlegend"] = False
        fig.add_shape(s)

    for annotation in source.layout.annotations:
        a = annotation.to_plotly_json()
        a["xref"] = _axis_ref(a.get("xref", "x"), xref)
        a["yref"] = _axis_ref(a.get("yref", "y"), yref)
        if a.get("axref") not in (None, "pixel"):
            a["axref"] = _axis_ref(a["axref"], xref)
        if a.get("ayref") not in (None, "pixel"):
            a["ayref"] = _axis_ref(a["ayref"], yref)
        fig.add_annotation(a)


def _animation_frames(source, offset, group):
    """Namespace frames and remap local trace indices to dashboard indices."""
    frames = []
    mapping = {
        str(fr.name) if fr.name is not None else str(i): f"{group}:{i}"
        for i, fr in enumerate(source.frames)
    }

    for i, frame in enumerate(source.frames):
        f = frame.to_plotly_json()
        if f.get("layout"):
            raise ValueError("The dashboard expects data-only animation frames.")
        old_name = str(frame.name) if frame.name is not None else str(i)
        f["name"] = mapping[old_name]
        f["group"] = group
        f["traces"] = [
            offset + j
            for j in f.get("traces", range(len(frame.data)))
        ]
        if f.get("baseframe") is not None:
            f["baseframe"] = mapping[str(f["baseframe"])]
        frames.append(go.Frame(f))

    return frames, mapping


def _remap_animation_command(command, mapping, group):
    args = command.get("args")
    if command.get("method") != "animate" or not args:
        return
    target = args[0]
    if target is None:
        args[0] = group  # Play only this animation's frames.
    elif isinstance(target, str):
        args[0] = mapping.get(target, group)
    elif isinstance(target, (tuple, list)):
        # [None] is the standard Plotly pause command.
        args[0] = [mapping.get(str(name), name) if name is not None else None
                   for name in target]


def _copy_animation_controls(source, mapping, group, xdom, ydom,
                             scene=False):
    menus, sliders = [], []
    center = sum(xdom) / 2
    width = xdom[1] - xdom[0]

    # Place controls below the right subplot, or inside the bottom of scene.
    for menu in source.layout.updatemenus:
        m = menu.to_plotly_json()
        for button in m.get("buttons", []):
            _remap_animation_command(button, mapping, group)
        if scene:
            m.update(x=center, xanchor="center", y=ydom[0] + 0.015,
                     yanchor="bottom")
        elif source.layout.sliders:
            m.update(x=xdom[0] + 0.01 * width, xanchor="left",
                     y=ydom[0] - 0.05, yanchor="top")
        else:
            m.update(x=center, xanchor="center", y=ydom[0] - 0.05,
                     yanchor="top")
        m["pad"] = dict(l=0, r=0, t=0, b=0)
        menus.append(m)

    for slider in source.layout.sliders:
        s = slider.to_plotly_json()
        for step in s.get("steps", []):
            _remap_animation_command(step, mapping, group)
        if scene:
            s.update(x=xdom[0] + 0.10 * width, len=0.8 * width,
                     y=ydom[0] + 0.07, yanchor="bottom")
        else:
            s.update(x=xdom[0] + 0.25 * width, len=0.72 * width,
                     y=ydom[0] - 0.05, yanchor="top")
        s.update(xanchor="left", lenmode="fraction",
                 pad=dict(l=0, r=0, t=0, b=0))
        sliders.append(s)

    return menus, sliders


def plot_coordination_dashboard(
    fig_trajectories, fig_angle_angle, fig_coupling, fig_variability,
    *, height=1180
):
    """Combine four figures in [[0,1],[0,2],[0,3]].

    Preserves the 3D scene, Cartesian axes, background bands, annotations,
    individual legends, and data-only animations. Each Play button selects
    its own frame group; Plotly has a shared animation queue per figure.
    """
    fig = make_subplots(
        rows=3, cols=2,
        specs=[
            [{"type": "scene", "rowspan": 3}, {"type": "xy"}],
            [None, {"type": "xy"}],
            [None, {"type": "xy"}],
        ],
        column_widths=[0.50, 0.50],
        row_heights=[0.40, 0.33, 0.27],
        horizontal_spacing=0.075,
        vertical_spacing=0.15,
        subplot_titles=[
            "Trajectories", "Angle-angle",
            "Coupling angle", "Coordination variability",
        ],
    )
    fig.update_layout(
        template="plotly_white",
        height=height,
        margin=dict(l=30, r=125, t=60, b=55),
        autosize=True,
    )

    sources = [
        (fig_trajectories, 1, 1, "trajectories", None, None, "legend"),
        (fig_angle_angle, 1, 2, "angle_angle", "x", "y", "legend2"),
        (fig_coupling, 2, 2, "coupling", "x2", "y2", "legend3"),
        (fig_variability, 3, 2, "variability", "x3", "y3", "legend4"),
    ]

    scene_layout = fig_trajectories.layout.scene.to_plotly_json()
    scene_layout.pop("domain", None)
    fig.layout.scene.update(scene_layout)

    all_frames, all_menus, all_sliders = [], [], []

    for source, row, col, group, xref, yref, legend_id in sources:
        offset = len(fig.data)
        for trace in source.data:
            fig.add_trace(trace, row=row, col=col)
            target = fig.data[-1]
            target.legend = legend_id
            if target.legendgroup:
                target.legendgroup = f"{group}:{target.legendgroup}"

        if xref is None:
            xdom = fig.layout.scene.domain.x
            ydom = fig.layout.scene.domain.y
        else:
            # Plotly's first Cartesian panel is xaxis/yaxis, excluding scene.
            xaxis_name = "xaxis" + xref[1:]
            yaxis_name = "yaxis" + yref[1:]
            _copy_axis(fig, source.layout.xaxis, xaxis_name)
            _copy_axis(fig, source.layout.yaxis, yaxis_name)
            xdom = fig.layout[xaxis_name].domain
            ydom = fig.layout[yaxis_name].domain
            _copy_shapes_and_annotations(fig, source, xref, yref)

        # Preserve independent legends and the original showlegend settings.
        legend = source.layout.legend.to_plotly_json()
        legend.update(x=min(1.02, xdom[1] + 0.012), y=ydom[1],
                      xanchor="left", yanchor="top",
                      xref="paper", yref="paper")
        # Keep right-hand legends compact enough for their assigned panel.
        legend.setdefault("font", {"size": 10})
        fig.update_layout({legend_id: legend})

        if source.frames:
            frames, mapping = _animation_frames(source, offset, group)
            all_frames.extend(frames)
            menus, sliders = _copy_animation_controls(
                source, mapping, group, xdom, ydom, scene=xref is None
            )
            all_menus.extend(menus)
            all_sliders.extend(sliders)

    fig.frames = all_frames
    fig.update_layout(updatemenus=all_menus, sliders=all_sliders)
    return fig
