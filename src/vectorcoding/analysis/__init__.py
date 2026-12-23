"""Codificação vetorial e variabilidade da coordenação.

Adaptado das rotinas MATLAB disponibilizadas pela Prof. Melissa Leandro
Celestino (UFPE), especialmente variability.m (28/03/2018), VectCode.m
e VectCodeTrials.m. As rotinas vector2019.m e vector_coding.m também
creditam J. A. Barela; os scripts remetem a Chang et al. (2008).
"""

import numpy as np


def vector_coding(angle_x, angle_y):
    """Calcula o ângulo de acoplamento (graus, 0–360).

    Entrada: dois arrays (n_cycles, n_samples), na mesma ordem de ciclos.
    Saída: (n_cycles, n_samples - 1). Deslocamentos nulos geram NaN.
    """
    x = np.asarray(angle_x, dtype=float)
    y = np.asarray(angle_y, dtype=float)

    if x.ndim != 2 or x.shape != y.shape or x.shape[1] < 2:
        raise ValueError("Os ângulos devem ter shape (n_cycles, n_samples) idêntico.")

    dx = np.diff(x, axis=1)
    dy = np.diff(y, axis=1)

    coupling = np.degrees(np.arctan2(dy, dx)) % 360
    invalid = (np.hypot(dx, dy) == 0) | ~np.isfinite(dx) | ~np.isfinite(dy)
    coupling[invalid] = np.nan
    coupling[coupling == 360] = 0.0

    return coupling


def _mean_components(coupling_angles):
    angles = np.radians(np.asarray(coupling_angles, dtype=float))
    if angles.ndim != 2 or angles.shape[0] < 1:
        raise ValueError("Informe um array (n_cycles, n_intervals).")
    return np.cos(angles).mean(axis=0), np.sin(angles).mean(axis=0)


def mean_coupling_angle(coupling_angles):
    """Calcula a média circular (graus) entre ciclos, um valor por intervalo."""
    c, s = _mean_components(coupling_angles)
    mean = np.degrees(np.arctan2(s, c)) % 360
    mean = np.where(np.hypot(c, s) <= 1e-12, np.nan, mean)
    mean[mean == 360] = 0.0
    return mean

def variability(coupling_angles):
    """Calcula a variabilidade entre ciclos: sqrt(2*(1-R))*180/pi.

    Entrada: (n_cycles, n_intervals), em graus; saída: (n_intervals,).
    Requer 2+ ciclos. NaN em qualquer ciclo propaga naquele intervalo.
    """
    c, s = _mean_components(coupling_angles)
    if np.shape(coupling_angles)[0] < 2:
        raise ValueError("São necessários pelo menos dois ciclos.")

    resultant = np.clip(np.hypot(c, s), 0, 1)
    return np.degrees(np.sqrt(2 * (1 - resultant)))

# classificacao
COORDINATION_PATTERNS = (
    "proximal",
    "in_phase",
    "distal",
    "anti_phase",
)


def classify_coordination(coupling_angles):
    """Classifica padrões de coordenação em quatro categorias.

    Adaptado da rotina vector2019.m, disponibilizada
    pela Prof. Melissa Leandro Celestino.
    Valores inválidos recebem -1.
    """
    angles = np.asarray(coupling_angles, dtype=float)
    patterns = np.full(angles.shape, -1, dtype=int)

    valid = np.isfinite(angles)
    sectors = np.floor(
        ((angles[valid] + 22.5) % 360) / 45
    ).astype(int)

    patterns[valid] = sectors % 4

    return patterns

def coordination_frequency(patterns):
    """Retorna frequência percentual por ciclo e padrão."""
    patterns = np.asarray(patterns)

    counts = np.stack([
        (patterns == i).sum(axis=1)
        for i in range(4)
    ], axis=1)

    total = counts.sum(axis=1, keepdims=True)

    return np.divide(
        100 * counts,
        total,
        out=np.full(counts.shape, np.nan),
        where=total > 0
    )