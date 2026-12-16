# Projeto ETL e Banco de Dados Relacional - Unimed

Projeto de modelagem de dados, implementação em PostgreSQL e carga ETL desenvolvida com Apache Hop, simulando o domínio de atendimentos médicos da Unimed Inconfidentes em Ouro Preto-MG.

## Tecnologias Utilizadas

Modelagem Conceitual e Lógica: brModelo
Banco de Dados: PostgreSQL (banco `dbvinicius`, schema `public`)
Geração de Dados: Python 3 (`csv`, `random`, `datetime`)
Ferramenta de ETL: Apache Hop 2.20.0

## Estrutura de Pastas

```text
├── docs/                  # Diagramas (DER), modelo lógico e evidências do banco
├── sql/
│   └── modelo_fisico.sql  # Script DDL de criação das tabelas e restrições (PK/FK)
├── scripts/
│   └── gerar_dados.py     # Script Python (seed=42) para geração dos CSVs
├── dados/                 # Arquivos de origem (.csv)
└── etl/                   # Pipelines do Apache Hop (.hpl)
