-- =========================================================================
-- 1. VALIDAÇÃO DE INTEGRIDADE E QUALIDADE DE DADOS (PÓS-ETL)
-- =========================================================================

-- 1A. Auditoria de integridade referencial (deve retornar 0 registros órfãos)
SELECT COUNT(*) AS atendimentos_orfaos
FROM public.atende a
LEFT JOIN public.pacientes p ON a.idpaciente = p.cpf
LEFT JOIN public.medicos m ON a.codmedico = m.cod_identificador
WHERE p.cpf IS NULL OR m.cod_identificador IS NULL;

-- 1B. Visão consolidada dos atendimentos (desnormalização para camada analítica)
SELECT 
    a.cod AS id_atendimento,
    p.nome AS paciente,
    c.nome_convenio AS convenio,
    c.registro_ans,
    m.nome AS medico,
    m.crm,
    m.especialidade
FROM public.atende a
INNER JOIN public.pacientes p ON a.idpaciente = p.cpf
INNER JOIN public.convenio c ON p.idconvenio = c.codigo
INNER JOIN public.medicos m ON a.codmedico = m.cod_identificador
ORDER BY a.cod;

-- =========================================================================
-- 2. CONSULTAS ANALÍTICAS DE BI (KPIs E RANKINGS)
-- =========================================================================

-- 2A. Distribuição de pacientes e atendimentos por Convênio (Share de Carteira)
SELECT 
    c.nome_convenio,
    c.registro_ans,
    COUNT(DISTINCT p.cpf) AS total_pacientes_cadastrados,
    COUNT(a.cod) AS total_atendimentos,
    ROUND(COUNT(a.cod) * 100.0 / SUM(COUNT(a.cod)) OVER (), 2) AS percentual_atendimentos
FROM public.convenio c
LEFT JOIN public.pacientes p ON c.codigo = p.idconvenio
LEFT JOIN public.atende a ON p.cpf = a.idpaciente
GROUP BY c.codigo, c.nome_convenio, c.registro_ans
ORDER BY total_atendimentos DESC;

-- 2B. Ranking de demanda por Especialidade Médica
SELECT 
    m.especialidade,
    COUNT(DISTINCT m.cod_identificador) AS qtd_medicos_ativos,
    COUNT(a.cod) AS total_atendimentos,
    ROUND(COUNT(a.cod) * 1.0 / COUNT(DISTINCT m.cod_identificador), 2) AS media_atendimentos_por_medico
FROM public.medicos m
LEFT JOIN public.atende a ON m.cod_identificador = a.codmedico
GROUP BY m.especialidade
ORDER BY total_atendimentos DESC;

-- 2C. Produtividade individual por Médico
SELECT 
    m.nome AS medico,
    m.crm,
    m.especialidade,
    COUNT(a.cod) AS total_consultas
FROM public.medicos m
LEFT JOIN public.atende a ON m.cod_identificador = a.codmedico
GROUP BY m.cod_identificador, m.nome, m.crm, m.especialidade
ORDER BY total_consultas DESC, m.nome ASC;

-- 2D. Taxa de recorrência e utilização de pacientes
SELECT 
    p.nome AS paciente,
    c.nome_convenio AS convenio,
    COUNT(a.cod) AS qtd_consultas,
    CASE 
        WHEN COUNT(a.cod) = 0 THEN 'Inativo (Sem consultas)'
        WHEN COUNT(a.cod) = 1 THEN 'Uso Único'
        ELSE 'Recorrente'
    END AS perfil_utilizacao
FROM public.pacientes p
INNER JOIN public.convenio c ON p.idconvenio = c.codigo
LEFT JOIN public.atende a ON p.cpf = a.idpaciente
GROUP BY p.cpf, p.nome, c.nome_convenio
ORDER BY qtd_consultas DESC, p.nome ASC;
