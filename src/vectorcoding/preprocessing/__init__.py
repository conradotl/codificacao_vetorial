import numpy as np
from scipy.interpolate import CubicSpline


def normalize_cycles(angle, foot_strikes, n_samples=100):
    """Reamostra um vetor 1D em ciclos (n_cycles, n_samples).

    Os eventos são índices inteiros crescentes do vetor, incluindo ambos
    os extremos de cada ciclo. Spline cúbica conforme a rotina MATLAB
    disponibilizada pela Prof. Melissa Leandro Celestino (vector2019.m).
    """
    angle = np.asarray(angle, dtype=float)
    events = np.asarray(foot_strikes)

    if angle.ndim != 1:
        raise ValueError("angle deve ser unidimensional.")
    if events.ndim != 1 or not np.issubdtype(events.dtype, np.integer):
        raise ValueError("foot_strikes deve ser um vetor de índices inteiros.")
    if events.size < 2 or np.any(events[1:] <= events[:-1]):
        raise ValueError("Informe pelo menos dois eventos em ordem crescente.")
    if events[0] < 0 or events[-1] >= angle.size:
        raise ValueError("Eventos fora dos limites do vetor.")
    if not isinstance(n_samples, (int, np.integer)) or n_samples < 2:
        raise ValueError("n_samples deve ser um inteiro maior ou igual a 2.")

    target = np.linspace(0, 1, n_samples)
    cycles = np.empty((events.size - 1, n_samples))

    for i, (start, end) in enumerate(zip(events[:-1], events[1:])):
        cycle = angle[int(start):int(end) + 1]
        if not np.isfinite(cycle).all():
            raise ValueError(f"Ciclo {i} contém valores não finitos.")
        time = np.linspace(0, 1, cycle.size)
        cycles[i] = CubicSpline(time, cycle)(target)

    return cycles
