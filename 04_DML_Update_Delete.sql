-- ============================================
-- SCRIPT DML - UPDATE E DELETE
-- Conservatório Harmonia Brasileira
-- ============================================

USE conservatorio_harmonia_brasileira;
SELECT DATABASE();

-- ============================================
-- COMANDOS UPDATE
-- ============================================

-- ============================================
-- UPDATE 1: Atualizar status de mensalidade para "Atrasado"
-- Mensalidades vencidas e ainda pendentes
-- ============================================
UPDATE mensalidade
SET status_pagamento = 'Atrasado'
WHERE data_vencimento < CURDATE()
  AND status_pagamento = 'Pendente';

SELECT 
    id_mensalidade,
    mes_referencia,
    ano_referencia,
    data_vencimento,
    status_pagamento,
    valor
FROM mensalidade
WHERE status_pagamento = 'Atrasado';

-- ============================================
-- UPDATE 2: Repor estoque de instrumentos
-- Apenas instrumentos com estoque < 5 unidades
-- ============================================
UPDATE produto
SET quantidade_disponivel = quantidade_disponivel + 10
WHERE tipo_produto = 'Instrumento'
  AND quantidade_disponivel < 5;

SELECT nome, tipo_produto, quantidade_disponivel
FROM produto
WHERE tipo_produto = 'Instrumento'
ORDER BY quantidade_disponivel;

-- ============================================
-- UPDATE 3: Atualizar contato de aluno
-- CPF: 123.456.789-01
-- ============================================
UPDATE aluno
SET telefone = '(11) 99999-8888',
    email = 'maria.silva.novo@email.com'
WHERE cpf = '123.456.789-01';

SELECT nome_completo, cpf, telefone, email
FROM aluno
WHERE cpf = '123.456.789-01';

-- ============================================
-- UPDATE 4: Encerrar turmas sem alunos (CORRIGIDO)
-- Usando JOIN para evitar erro 1093 no MySQL
-- ============================================
UPDATE turma t
JOIN sala s ON s.id_sala = t.id_sala
SET t.status_turma = 'Cancelada'
WHERE t.vagas_disponiveis = s.capacidade_alunos
  AND t.status_turma = 'Ativa';

SELECT 
    codigo_turma,
    dia_semana,
    horario_inicio,
    vagas_disponiveis,
    status_turma
FROM turma
WHERE status_turma = 'Cancelada';

-- ============================================
-- COMANDOS DELETE
-- ============================================

-- ============================================
-- DELETE 1: Remover frequências de matrículas canceladas
-- ============================================
DELETE FROM frequencia
WHERE id_matricula IN (
    SELECT id_matricula
    FROM matricula
    WHERE status_matricula = 'Cancelada'
);

SELECT COUNT(*) AS Total_Frequencias_Restantes
FROM frequencia;

-- ============================================
-- DELETE 2: Remover produtos descontinuados sem vendas
-- ============================================
DELETE FROM produto
WHERE quantidade_disponivel = 0
  AND id_produto NOT IN (
      SELECT DISTINCT id_produto
      FROM item_venda
  );

SELECT nome, tipo_produto, quantidade_disponivel
FROM produto
ORDER BY quantidade_disponivel;

-- ============================================
-- DELETE 3: Remover matrículas duplicadas
-- Mantém a matrícula mais recente
-- ============================================
DELETE m1 FROM matricula m1
INNER JOIN matricula m2
    ON m1.id_aluno = m2.id_aluno
   AND m1.id_turma = m2.id_turma
   AND m1.id_matricula < m2.id_matricula
WHERE m1.status_matricula = m2.status_matricula;

SELECT 
    id_aluno,
    id_turma,
    COUNT(*) AS Qtd_Matriculas
FROM matricula
GROUP BY id_aluno, id_turma
HAVING COUNT(*) > 1;

-- ============================================
-- DELETE 4: Remover pagamentos de teste (valor 0)
-- ============================================
DELETE FROM pagamento
WHERE valor_pago = 0;

SELECT 
    COUNT(*) AS Total_Pagamentos_Validos,
    SUM(valor_pago) AS Valor_Total_Recebido
FROM pagamento;

-- ============================================
-- CONSULTAS DE VERIFICAÇÃO GERAL
-- ============================================

SELECT status_pagamento, COUNT(*) AS Quantidade, SUM(valor) AS Valor_Total
FROM mensalidade
GROUP BY status_pagamento;

SELECT COUNT(DISTINCT m.id_aluno) AS Total_Alunos_Ativos
FROM matricula m
WHERE m.status_matricula = 'Ativa';

SELECT 
    t.codigo_turma,
    t.dia_semana,
    (s.capacidade_alunos - t.vagas_disponiveis) AS Alunos_Matriculados,
    s.capacidade_alunos AS Capacidade,
    t.status_turma
FROM turma t
JOIN sala s ON t.id_sala = s.id_sala
ORDER BY t.dia_semana, t.horario_inicio;

-- ============================================
-- FIM DO SCRIPT UPDATE E DELETE
-- ============================================
