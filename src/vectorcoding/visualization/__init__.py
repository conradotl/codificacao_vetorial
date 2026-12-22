"""Reserved for visualization functions."""

import numpy as np
import plotly.graph_objects as go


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