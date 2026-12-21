# vectorcoding

Biblioteca Python para análise de dados cinemáticos e codificação vetorial.

## Instalação

```bash
pip install -e ".[dev]"
```

## Importação de dados Vicon

O parser inicial aceita exportações TXT (tabulação) e CSV (vírgula) com os blocos
`Events`, `Model Outputs` e `Trajectories`, tal como no arquivo de exemplo.
A frequência é lida separadamente em cada bloco. A saída é um dicionário
compatível com JSON; mantém os frames originais, subframes, nomes completos,
componentes, unidades e todos os valores (ausentes ou NaN tornam-se `null`).
Não calcula eventos novos nem altera os dados.

```python
import json
from vectorcoding import parse_vicon

data = parse_vicon("data/arquivo.txt")
with open("data/arquivo.json", "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, allow_nan=False)
```

Cada bloco de sinais contém `sample_rate_hz`, `frame`, `sub_frame` e
`channels` (dicionário cujas chaves são os rótulos originais do Vicon).
Cada canal contém `components`, `units` e `values` (amostras × componentes).

Para marcadores XYZ com unidades homogêneas:

```python
import numpy as np

channels = data["trajectories"]["channels"]
labels = list(channels)
coords = np.stack([np.asarray(channels[k]["values"], dtype=float)
                   for k in labels], axis=1)
# coords.shape = (n_frames, n_markers, 3); unidades originais
```

Os eventos são registros com `subject`, `context`, `name`, `time_s` e
`description`. O parser mantém o tempo original; o alinhamento de eventos a
frames deverá ser implementado separadamente, considerando a convenção temporal
da exportação e os subframes.

Formatos binários (C3D), Devices e layouts alternativos não foram validados.
UTF-8 com ou sem BOM é o padrão; use `encoding="cp1252"` para exportações
Windows que precisem dessa codificação.

## Testes

```bash
python -m unittest discover -s tests -v
```

## Organização

- `src/vectorcoding/io/`: importadores.
- `src/vectorcoding/preprocessing/`: filtragem, eventos e ciclos (futuro).
- `src/vectorcoding/analysis/`: vector coding e variabilidade (futuro).
- `src/vectorcoding/visualization/`: visualização 3D e plots (futuro).
- `notebooks/`: exemplos exploratórios.
- `data/`: dados locais, excluídos do Git.

A implementação científica e o Shiny app serão desenvolvidos em etapas
posteriores. O repositório não inclui dados reais dos participantes.
