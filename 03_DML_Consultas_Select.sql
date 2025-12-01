-- ============================================
-- SCRIPT DML - CONSULTAS SELECT
-- Conservatório Harmonia Brasileira
-- ============================================

USE conservatorio_harmonia_brasileira;

-- ============================================
-- CONSULTA 1: Listar todos os alunos com suas turmas e professores
-- Objetivo: Visualizar o relacionamento aluno-turma-professor
-- Técnicas: JOIN, ORDER BY
-- ============================================
SELECT 
    a.nome_completo AS Aluno,
    a.telefone AS Telefone_Aluno,
    t.codigo_turma AS Código_Turma,
    d.nome AS Disciplina,
    p.nome_completo AS Professor,
    t.dia_semana AS Dia,
    t.horario_inicio AS Horário_Início,
    m.status_matricula AS Status
FROM aluno a
INNER JOIN matricula m ON a.id_aluno = m.id_aluno
INNER JOIN turma t ON m.id_turma = t.id_turma
INNER JOIN disciplina d ON t.id_disciplina = d.id_disciplina
INNER JOIN professor p ON t.id_professor = p.id_professor
WHERE m.status_matricula = 'Ativa'
ORDER BY a.nome_completo, t.dia_semana;

-- ============================================
-- CONSULTA 2: Relatório financeiro de inadimplência
-- Objetivo: Identificar mensalidades atrasadas e pendentes
-- Técnicas: JOIN, WHERE com múltiplas condições, ORDER BY
-- ============================================
SELECT 
    a.nome_completo AS Aluno,
    a.telefone AS Contato,
    m.mes_referencia AS Mês,
    m.ano_referencia AS Ano,
    m.valor AS Valor_R$,
    m.data_vencimento AS Vencimento,
    m.status_pagamento AS Status,
    DATEDIFF(CURDATE(), m.data_vencimento) AS Dias_Atraso
FROM mensalidade m
INNER JOIN matricula mat ON m.id_matricula = mat.id_matricula
INNER JOIN aluno a ON mat.id_aluno = a.id_aluno
WHERE m.status_pagamento IN ('Atrasado', 'Pendente')
    AND mat.status_matricula = 'Ativa'
ORDER BY m.data_vencimento ASC;

-- ============================================
-- CONSULTA 3: Top 5 produtos mais vendidos
-- Objetivo: Análise de vendas para gestão de estoque
-- Técnicas: JOIN, GROUP BY, COUNT, ORDER BY, LIMIT
-- ============================================
SELECT 
    p.nome AS Produto,
    p.tipo_produto AS Tipo,
    COUNT(iv.id_item_venda) AS Qtd_Vendas,
    SUM(iv.quantidade) AS Unidades_Vendidas,
    SUM(iv.subtotal) AS Receita_Total_R$,
    p.quantidade_disponivel AS Estoque_Atual
FROM produto p
INNER JOIN item_venda iv ON p.id_produto = iv.id_produto
GROUP BY p.id_produto, p.nome, p.tipo_produto, p.quantidade_disponivel
ORDER BY Qtd_Vendas DESC, Receita_Total_R$ DESC
LIMIT 5;

-- ============================================
-- CONSULTA 4: Grade horária completa por dia da semana
-- Objetivo: Visualizar ocupação de salas e organização de horários
-- Técnicas: JOIN, WHERE, ORDER BY
-- ============================================
SELECT 
    t.dia_semana AS Dia,
    t.horario_inicio AS Horário,
    s.numero_sala AS Sala,
    d.nome AS Disciplina,
    p.nome_completo AS Professor,
    t.tipo_turma AS Tipo,
    (s.capacidade_alunos - t.vagas_disponiveis) AS Alunos_Matriculados,
    s.capacidade_alunos AS Capacidade_Total,
    t.status_turma AS Status
FROM turma t
INNER JOIN sala s ON t.id_sala = s.id_sala
INNER JOIN disciplina d ON t.id_disciplina = d.id_disciplina
INNER JOIN professor p ON t.id_professor = p.id_professor
WHERE t.status_turma = 'Ativa'
ORDER BY 
    FIELD(t.dia_semana, 'Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'),
    t.horario_inicio;

-- ============================================
-- CONSULTA 5: Relatório de frequência por aluno
-- Objetivo: Acompanhar assiduidade dos alunos
-- Técnicas: JOIN, GROUP BY, COUNT, CASE, HAVING
-- ============================================
SELECT 
    a.nome_completo AS Aluno,
    d.nome AS Disciplina,
    COUNT(f.id_frequencia) AS Total_Aulas,
    SUM(CASE WHEN f.status_presenca = 'Presente' THEN 1 ELSE 0 END) AS Presenças,
    SUM(CASE WHEN f.status_presenca = 'Ausente' THEN 1 ELSE 0 END) AS Faltas,
    SUM(CASE WHEN f.status_presenca = 'Justificado' THEN 1 ELSE 0 END) AS Faltas_Justificadas,
    ROUND(
        (SUM(CASE WHEN f.status_presenca = 'Presente' THEN 1 ELSE 0 END) * 100.0) / COUNT(f.id_frequencia), 
        2
    ) AS Percentual_Presença
FROM aluno a
INNER JOIN matricula m ON a.id_aluno = m.id_aluno
INNER JOIN frequencia f ON m.id_matricula = f.id_matricula
INNER JOIN turma t ON m.id_turma = t.id_turma
INNER JOIN disciplina d ON t.id_disciplina = d.id_disciplina
WHERE m.status_matricula = 'Ativa'
GROUP BY a.id_aluno, a.nome_completo, d.nome
HAVING COUNT(f.id_frequencia) > 0
ORDER BY a.nome_completo;

-- ============================================
-- FIM DAS CONSULTAS SELECT
-- ============================================