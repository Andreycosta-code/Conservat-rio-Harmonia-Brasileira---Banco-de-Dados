-- ============================================
-- SCRIPT DML - INSERÇÃO DE DADOS
-- Conservatório Harmonia Brasileira
-- ============================================

USE conservatorio_harmonia_brasileira;

-- ============================================
-- INSERÇÃO: ALUNOS
-- ============================================
INSERT INTO aluno (nome_completo, cpf, data_nascimento, telefone, email, endereco_completo, nome_responsavel_financeiro, cpf_responsavel, telefone_responsavel) VALUES
('Maria Silva Santos', '123.456.789-01', '2005-08-15', '(11) 98765-4321', 'maria.silva@email.com', 'Rua das Flores, 123, São Paulo - SP', 'João Silva Santos', '987.654.321-01', '(11) 97654-3210'),
('Pedro Oliveira Costa', '234.567.890-12', '1998-03-22', '(21) 91234-5678', 'pedro.oliveira@email.com', 'Av. Atlântica, 456, Rio de Janeiro - RJ', NULL, NULL, NULL),
('Ana Paula Souza', '345.678.901-23', '2008-11-30', '(11) 93456-7890', 'ana.souza@email.com', 'Rua dos Músicos, 789, São Paulo - SP', 'Carlos Souza', '876.543.210-98', '(11) 92345-6789'),
('Lucas Fernandes', '456.789.012-34', '2002-06-10', '(31) 94567-8901', 'lucas.fernandes@email.com', 'Rua Harmonia, 321, Belo Horizonte - MG', NULL, NULL, NULL),
('Juliana Almeida', '567.890.123-45', '2006-01-25', '(11) 95678-9012', 'juliana.almeida@email.com', 'Av. Paulista, 654, São Paulo - SP', 'Márcia Almeida', '765.432.109-87', '(11) 91234-5678'),
('Roberto Carlos Lima', '678.901.234-56', '1995-09-18', '(21) 96789-0123', 'roberto.lima@email.com', 'Rua Copacabana, 987, Rio de Janeiro - RJ', NULL, NULL, NULL),
('Camila Rodrigues', '789.012.345-67', '2007-04-12', '(11) 97890-1234', 'camila.rodrigues@email.com', 'Rua da Música, 147, São Paulo - SP', 'José Rodrigues', '654.321.098-76', '(11) 90123-4567'),
('Fernando Santos', '890.123.456-78', '2000-12-05', '(31) 98901-2345', 'fernando.santos@email.com', 'Av. Brasil, 258, Belo Horizonte - MG', NULL, NULL, NULL),
('Beatriz Costa', '901.234.567-89', '2009-07-20', '(11) 99012-3456', 'beatriz.costa@email.com', 'Rua MPB, 369, São Paulo - SP', 'Sandra Costa', '543.210.987-65', '(11) 89012-3456'),
('Gabriel Pereira', '012.345.678-90', '2003-02-14', '(21) 90123-4567', 'gabriel.pereira@email.com', 'Rua Samba, 741, Rio de Janeiro - RJ', NULL, NULL, NULL);

-- ============================================
-- INSERÇÃO: PROFESSORES
-- ============================================
INSERT INTO professor (nome_completo, cpf, telefone, email, especialidade_principal) VALUES
('Carlos Mendes Silva', '111.222.333-44', '(11) 98111-2222', 'carlos.mendes@conservatorio.com', 'Violão'),
('Patrícia Lima Costa', '222.333.444-55', '(11) 98222-3333', 'patricia.lima@conservatorio.com', 'Canto'),
('João Pedro Santos', '333.444.555-66', '(11) 98333-4444', 'joao.pedro@conservatorio.com', 'Percussão'),
('Marina Souza Alves', '444.555.666-77', '(11) 98444-5555', 'marina.souza@conservatorio.com', 'Cavaquinho'),
('Ricardo Oliveira', '555.666.777-88', '(11) 98555-6666', 'ricardo.oliveira@conservatorio.com', 'Flauta');

-- ============================================
-- INSERÇÃO: INSTRUMENTOS
-- ============================================
INSERT INTO instrumento (nome, categoria) VALUES
('Violão', 'Cordas'),
('Cavaquinho', 'Cordas'),
('Pandeiro', 'Percussão'),
('Atabaque', 'Percussão'),
('Flauta Transversal', 'Sopro'),
('Canto', 'Vocal');

-- ============================================
-- INSERÇÃO: PROFESSOR_INSTRUMENTO
-- ============================================
INSERT INTO professor_instrumento (id_professor, id_instrumento, nivel_proficiencia) VALUES
(1, 1, 'Avançado'),    -- Carlos: Violão
(1, 2, 'Intermediário'), -- Carlos: Cavaquinho
(2, 6, 'Avançado'),    -- Patrícia: Canto
(3, 3, 'Avançado'),    -- João: Pandeiro
(3, 4, 'Avançado'),    -- João: Atabaque
(4, 2, 'Avançado'),    -- Marina: Cavaquinho
(4, 1, 'Intermediário'), -- Marina: Violão
(5, 5, 'Avançado');    -- Ricardo: Flauta

-- ============================================
-- INSERÇÃO: DISCIPLINAS
-- ============================================
INSERT INTO disciplina (id_instrumento, nome, nivel, carga_horaria_mensal, valor_mensalidade) VALUES
(1, 'Violão MPB Iniciante', 'Iniciante', 8, 350.00),
(1, 'Violão MPB Intermediário', 'Intermediário', 8, 420.00),
(1, 'Violão MPB Avançado', 'Avançado', 8, 500.00),
(2, 'Cavaquinho Choro Iniciante', 'Iniciante', 8, 320.00),
(2, 'Cavaquinho Choro Intermediário', 'Intermediário', 8, 380.00),
(3, 'Percussão Brasileira Iniciante', 'Iniciante', 8, 300.00),
(3, 'Percussão Brasileira Intermediário', 'Intermediário', 8, 360.00),
(4, 'Atabaque e Ritmos Afro', 'Intermediário', 8, 340.00),
(5, 'Flauta em MPB', 'Iniciante', 8, 380.00),
(6, 'Canto Popular', 'Intermediário', 8, 450.00);

-- ============================================
-- INSERÇÃO: SALAS
-- ============================================
INSERT INTO sala (numero_sala, capacidade_alunos, recursos_disponiveis) VALUES
('Sala 1', 1, 'Isolamento acústico, Cadeira, Estante'),
('Sala 2', 1, 'Piano, Isolamento acústico'),
('Sala 3', 10, 'Cadeiras, Quadro branco, Projetor'),
('Sala 4', 8, 'Bateria, Percussão, Amplificadores'),
('Sala 5', 6, 'Violões, Cavaquinhos, Estantes');

-- ============================================
-- INSERÇÃO: TURMAS
-- ============================================
INSERT INTO turma (codigo_turma, id_disciplina, id_professor, id_sala, tipo_turma, dia_semana, horario_inicio, horario_fim, vagas_disponiveis, status_turma) VALUES
('VIO-INI-SEG18', 1, 1, 5, 'Grupo', 'Segunda', '18:00:00', '19:00:00', 2, 'Ativa'),
('VIO-INT-TER19', 2, 1, 1, 'Individual', 'Terça', '19:00:00', '20:00:00', 0, 'Ativa'),
('VIO-AVA-QUA20', 3, 1, 1, 'Individual', 'Quarta', '20:00:00', '21:00:00', 0, 'Ativa'),
('CAV-INI-QUI18', 4, 4, 5, 'Grupo', 'Quinta', '18:00:00', '19:00:00', 3, 'Ativa'),
('PER-INI-SEX19', 6, 3, 4, 'Grupo', 'Sexta', '19:00:00', '20:00:00', 4, 'Ativa'),
('CAN-INT-SAB14', 10, 2, 2, 'Individual', 'Sábado', '14:00:00', '15:00:00', 0, 'Ativa'),
('FLA-INI-SEG20', 9, 5, 3, 'Grupo', 'Segunda', '20:00:00', '21:00:00', 5, 'Ativa');

-- ============================================
-- INSERÇÃO: MATRÍCULAS
-- ============================================
INSERT INTO matricula (id_aluno, id_turma, data_matricula, status_matricula) VALUES
(1, 1, '2025-01-10', 'Ativa'),  -- Maria: Violão Iniciante
(2, 2, '2025-01-15', 'Ativa'),  -- Pedro: Violão Intermediário
(3, 4, '2025-01-12', 'Ativa'),  -- Ana: Cavaquinho
(4, 3, '2025-01-08', 'Ativa'),  -- Lucas: Violão Avançado
(5, 1, '2025-01-10', 'Ativa'),  -- Juliana: Violão Iniciante
(6, 6, '2025-01-20', 'Ativa'),  -- Roberto: Canto
(7, 5, '2025-01-18', 'Ativa'),  -- Camila: Percussão
(8, 7, '2025-01-22', 'Ativa'),  -- Fernando: Flauta
(9, 5, '2025-01-18', 'Ativa'),  -- Beatriz: Percussão
(10, 4, '2025-01-12', 'Ativa'); -- Gabriel: Cavaquinho

-- ============================================
-- INSERÇÃO: FREQUÊNCIAS
-- ============================================
INSERT INTO frequencia (id_matricula, data_aula, status_presenca, observacoes) VALUES
(1, '2025-01-13', 'Presente', 'Boa participação'),
(1, '2025-01-20', 'Presente', NULL),
(2, '2025-01-16', 'Presente', 'Excelente evolução'),
(2, '2025-01-23', 'Ausente', 'Avisou com antecedência'),
(3, '2025-01-16', 'Presente', NULL),
(4, '2025-01-15', 'Presente', 'Técnica aprimorada'),
(5, '2025-01-13', 'Presente', NULL),
(6, '2025-01-25', 'Presente', 'Ótima afinação'),
(7, '2025-01-24', 'Presente', NULL),
(8, '2025-01-27', 'Justificado', 'Atestado médico');

-- ============================================
-- INSERÇÃO: MENSALIDADES
-- ============================================
INSERT INTO mensalidade (id_matricula, mes_referencia, ano_referencia, valor, data_vencimento, status_pagamento) VALUES
(1, 1, 2025, 350.00, '2025-02-10', 'Pago'),
(1, 2, 2025, 350.00, '2025-03-10', 'Pendente'),
(2, 1, 2025, 420.00, '2025-02-15', 'Pago'),
(3, 1, 2025, 320.00, '2025-02-12', 'Atrasado'),
(4, 1, 2025, 500.00, '2025-02-08', 'Pago'),
(5, 1, 2025, 350.00, '2025-02-10', 'Pendente'),
(6, 1, 2025, 450.00, '2025-02-20', 'Pago'),
(7, 1, 2025, 300.00, '2025-02-18', 'Pendente'),
(8, 1, 2025, 380.00, '2025-02-22', 'Pago'),
(9, 1, 2025, 300.00, '2025-02-18', 'Atrasado');

-- ============================================
-- INSERÇÃO: PAGAMENTOS
-- ============================================
INSERT INTO pagamento (id_mensalidade, data_pagamento, valor_pago, forma_pagamento, comprovante) VALUES
(1, '2025-02-08', 350.00, 'PIX', 'PIX20250208001'),
(2, '2025-02-14', 420.00, 'Cartão Crédito', 'CC20250214002'),
(4, '2025-02-07', 500.00, 'PIX', 'PIX20250207003'),
(6, '2025-02-19', 450.00, 'Cartão Débito', 'CD20250219004'),
(8, '2025-02-21', 380.00, 'Dinheiro', NULL);

-- ============================================
-- INSERÇÃO: PRODUTOS
-- ============================================
INSERT INTO produto (nome, tipo_produto, marca_ou_compositor, preco, quantidade_disponivel, descricao) VALUES
('Violão Giannini Folk', 'Instrumento', 'Giannini', 850.00, 5, 'Violão folk com cordas de aço'),
('Cavaquinho Rozini', 'Instrumento', 'Rozini', 650.00, 3, 'Cavaquinho profissional'),
('Pandeiro Gope', 'Instrumento', 'Gope', 280.00, 8, 'Pandeiro 10 polegadas'),
('Método Violão MPB Vol. 1', 'Partitura', 'Henrique Pinto', 45.00, 15, 'Livro com exercícios e repertório'),
('Songbook Chico Buarque', 'Partitura', 'Chico Buarque', 65.00, 10, 'Coletânea cifrada'),
('Flauta Yamaha YFL-222', 'Instrumento', 'Yamaha', 1850.00, 2, 'Flauta transversal estudante'),
('Método Cavaquinho Choro', 'Partitura', 'Henrique Cazes', 50.00, 12, 'Técnicas e repertório'),
('Atabaque Médio', 'Instrumento', 'Artesanal', 420.00, 4, 'Atabaque de 90cm');

-- ============================================
-- INSERÇÃO: VENDAS
-- ============================================
INSERT INTO venda (id_aluno, data_venda, valor_total, forma_pagamento) VALUES
(1, '2025-01-10', 895.00, 'Cartão Crédito'),
(3, '2025-01-12', 700.00, 'PIX'),
(7, '2025-01-18', 280.00, 'Dinheiro'),
(8, '2025-01-22', 1895.00, 'Cartão Débito'),
(4, '2025-01-25', 65.00, 'PIX');

-- ============================================
-- INSERÇÃO: ITENS DE VENDA
-- ============================================
INSERT INTO item_venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(1, 1, 1, 850.00, 850.00),   -- Maria: Violão
(1, 4, 1, 45.00, 45.00),     -- Maria: Método Violão
(2, 2, 1, 650.00, 650.00),   -- Ana: Cavaquinho
(2, 7, 1, 50.00, 50.00),     -- Ana: Método Cavaquinho
(3, 3, 1, 280.00, 280.00),   -- Camila: Pandeiro
(4, 6, 1, 1850.00, 1850.00), -- Fernando: Flauta
(4, 4, 1, 45.00, 45.00),     -- Fernando: Método
(5, 5, 1, 65.00, 65.00);     -- Lucas: Songbook

-- ============================================
-- FIM DO SCRIPT INSERT
-- ============================================