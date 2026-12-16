import csv
import random
from datetime import datetime, timedelta

# Configuração de semente para reprodutibilidade
random.seed(42)

# 1. Geração de Convênios (convenio.csv)
convenios = [
    (1, "Unimed Básico", "Enfermaria", "Municipal"),
    (2, "Unimed Clássico", "Apartamento", "Estadual"),
    (3, "Unimed Estilo", "Apartamento", "Nacional"),
    (4, "Unimed Exclusivo", "VIP", "Nacional"),
    (5, "Unimed Empresarial", "Enfermaria", "Regional"),
]

with open("convenio.csv", mode="w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f, delimiter=";")
    writer.writerow(["id_convenio", "nome_plano", "acomodacao", "abrangencia"])
    writer.writerows(convenios)

# 2. Geração de Médicos (medicos.csv)
especialidades = [
    "Cardiologia", "Ortopedia", "Pediatria", "Dermatologia",
    "Ginecologia", "Clínica Geral", "Neurologia", "Oftalmologia"
]
nomes_medicos = [
    "Dr. Carlos Andrade", "Dra. Mariana Costa", "Dr. Roberto Silva",
    "Dra. Fernanda Lima", "Dr. João Pedro Alves", "Dra. Juliana Rocha",
    "Dr. Marcos Vinícius", "Dra. Camila Souza", "Dr. Ricardo Mendes",
    "Dra. Beatriz Oliveira"
]

medicos = []
for i, nome in enumerate(nomes_medicos, start=1):
    crm = f"CRM-MG {10000 + i * 37}"
    esp = especialidades[i % len(especialidades)]
    medicos.append((i, crm, nome, esp))

with open("medicos.csv", mode="w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f, delimiter=";")
    writer.writerow(["id_medico", "crm", "nome_medico", "especialidade"])
    writer.writerows(medicos)

# 3. Geração de Pacientes (pacientes.csv)
primeiros_nomes = ["Lucas", "Ana", "Gabriel", "Larissa", "Mateus", "Júlia", "Rafael", "Amanda", "Bruno", "Letícia"]
sobrenomes = ["Pereira", "Santos", "Oliveira", "Ferreira", "Rodrigues", "Almeida", "Nascimento", "Lima", "Araújo", "Carvalho"]

pacientes = []
for i in range(1, 51):
    nome = f"{random.choice(primeiros_nomes)} {random.choice(sobrenomes)}"
    cpf = f"{random.randint(100,999)}.{random.randint(100,999)}.{random.randint(100,999)}-{random.randint(10,99)}"
    data_nasc = (datetime(1955, 1, 1) + timedelta(days=random.randint(0, 22000))).strftime("%Y-%m-%d")
    id_conv = random.randint(1, len(convenios))
    pacientes.append((i, nome, cpf, data_nasc, id_conv))

with open("pacientes.csv", mode="w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f, delimiter=";")
    writer.writerow(["id_paciente", "nome_paciente", "cpf", "data_nascimento", "id_convenio"])
    writer.writerows(pacientes)

# 4. Geração de Atendimentos (atende.csv)
tipos_atendimento = ["Consulta Eletiva", "Pronto Atendimento", "Retorno", "Exame Especializado"]
status_lista = ["Realizado", "Realizado", "Realizado", "Cancelado"]

atendimentos = []
for i in range(1, 151):
    id_med = random.randint(1, len(medicos))
    id_pac = random.randint(1, len(pacientes))
    data_atend = (datetime(2025, 1, 1) + timedelta(days=random.randint(0, 360))).strftime("%Y-%m-%d")
    tipo = random.choice(tipos_atendimento)
    valor = round(random.uniform(120.0, 650.0), 2)
    status = random.choice(status_lista)
    atendimentos.append((i, id_med, id_pac, data_atend, tipo, valor, status))

with open("atende.csv", mode="w", newline="", encoding="utf-8") as f:
    writer = csv.writer(f, delimiter=";")
    writer.writerow(["id_atendimento", "id_medico", "id_paciente", "data_atendimento", "tipo_atendimento", "valor_consulta", "status"])
    writer.writerows(atendimentos)

print("Arquivos CSV gerados com sucesso!")