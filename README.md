\# Projeto ETL \& Banco de Dados Relacional — Domínio Unimed



Projeto acadêmico de modelagem de dados, implementação em \*\*PostgreSQL\*\* e pipeline de Extração, Transformação e Carga (\*\*ETL\*\*) desenvolvido com \*\*Apache Hop\*\*.



\## Arquitetura e Tecnologias



\* \*\*Modelagem Conceitual e Lógica:\*\* brModelo

\* \*\*SGBD:\*\* PostgreSQL (Banco `dbvinicius`, Schema `public`)

\* \*\*Geração de Dados Sintéticos:\*\* Python 3 (`csv`, `random`, `datetime`)

\* \*\*Ferramenta de ETL:\*\* Apache Hop (v2.20.0)



\## Estrutura do Repositório



```text

├── docs/                  # Diagramas (DER), modelo lógico e evidências do banco

├── sql/

│   └── modelo\_fisico.sql  # Script DDL de criação das tabelas e restrições (PK/FK)

├── scripts/

│   └── gerar\_dados.py     # Script Python reprodutível (seed=42) para geração dos CSVs

├── dados/                 # Arquivos planos de origem (.csv)

└── etl/                   # Pipelines modulares do Apache Hop (.hpl)

