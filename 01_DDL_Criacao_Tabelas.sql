-- ============================================
-- SCRIPT DDL - CRIAÇÃO DO BANCO DE DADOS
-- Conservatório Harmonia Brasileira
-- ============================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS conservatorio_harmonia_brasileira;
USE conservatorio_harmonia_brasileira;

-- ============================================
-- TABELA: ALUNO
-- ============================================
CREATE TABLE aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    endereco_completo VARCHAR(200),
    nome_responsavel_financeiro VARCHAR(100),
    cpf_responsavel VARCHAR(14),
    telefone_responsavel VARCHAR(15),
    data_cadastro DATE DEFAULT (CURRENT_DATE)
);

-- ============================================
-- TABELA: PROFESSOR
-- ============================================
CREATE TABLE professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    especialidade_principal VARCHAR(50),
    data_contratacao DATE DEFAULT (CURRENT_DATE)
);

-- ============================================
-- TABELA: INSTRUMENTO
-- ============================================
CREATE TABLE instrumento (
    id_instrumento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    categoria ENUM('Cordas', 'Percussão', 'Sopro', 'Vocal') NOT NULL
);

-- ============================================
-- TABELA: PROFESSOR_INSTRUMENTO (Associativa)
-- ============================================
CREATE TABLE professor_instrumento (
    id_professor INT NOT NULL,
    id_instrumento INT NOT NULL,
    nivel_proficiencia ENUM('Básico', 'Intermediário', 'Avançado') NOT NULL,
    PRIMARY KEY (id_professor, id_instrumento),
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor) ON DELETE CASCADE,
    FOREIGN KEY (id_instrumento) REFERENCES instrumento(id_instrumento) ON DELETE CASCADE
);

-- ============================================
-- TABELA: DISCIPLINA
-- ============================================
CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    id_instrumento INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    nivel ENUM('Iniciante', 'Intermediário', 'Avançado') NOT NULL,
    carga_horaria_mensal INT NOT NULL,
    valor_mensalidade DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_instrumento) REFERENCES instrumento(id_instrumento) ON DELETE RESTRICT
);

-- ============================================
-- TABELA: SALA
-- ============================================
CREATE TABLE sala (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    numero_sala VARCHAR(20) NOT NULL UNIQUE,
    capacidade_alunos INT NOT NULL,
    recursos_disponiveis VARCHAR(200)
);

-- ============================================
-- TABELA: TURMA
-- ============================================
CREATE TABLE turma (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    codigo_turma VARCHAR(30) NOT NULL UNIQUE,
    id_disciplina INT NOT NULL,
    id_professor INT NOT NULL,
    id_sala INT NOT NULL,
    tipo_turma ENUM('Individual', 'Grupo') NOT NULL,
    dia_semana ENUM('Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado') NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_fim TIME NOT NULL,
    vagas_disponiveis INT NOT NULL,
    status_turma ENUM('Ativa', 'Cancelada', 'Encerrada') DEFAULT 'Ativa',
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina) ON DELETE RESTRICT,
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor) ON DELETE RESTRICT,
    FOREIGN KEY (id_sala) REFERENCES sala(id_sala) ON DELETE RESTRICT
);

-- ============================================
-- TABELA: MATRICULA (Associativa)
-- ============================================
CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_turma INT NOT NULL,
    data_matricula DATE DEFAULT (CURRENT_DATE),
    status_matricula ENUM('Ativa', 'Cancelada', 'Concluída') DEFAULT 'Ativa',
    data_cancelamento DATE,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno) ON DELETE CASCADE,
    FOREIGN KEY (id_turma) REFERENCES turma(id_turma) ON DELETE CASCADE
);

-- ============================================
-- TABELA: FREQUENCIA
-- ============================================
CREATE TABLE frequencia (
    id_frequencia INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    data_aula DATE NOT NULL,
    status_presenca ENUM('Presente', 'Ausente', 'Justificado') NOT NULL,
    observacoes TEXT,
    FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula) ON DELETE CASCADE
);

-- ============================================
-- TABELA: MENSALIDADE
-- ============================================
CREATE TABLE mensalidade (
    id_mensalidade INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    mes_referencia INT NOT NULL CHECK (mes_referencia BETWEEN 1 AND 12),
    ano_referencia INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    status_pagamento ENUM('Pendente', 'Pago', 'Atrasado') DEFAULT 'Pendente',
    FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula) ON DELETE CASCADE
);

-- ============================================
-- TABELA: PAGAMENTO
-- ============================================
CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_mensalidade INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,
    forma_pagamento ENUM('Dinheiro', 'PIX', 'Cartão Débito', 'Cartão Crédito', 'Boleto') NOT NULL,
    comprovante VARCHAR(100),
    FOREIGN KEY (id_mensalidade) REFERENCES mensalidade(id_mensalidade) ON DELETE RESTRICT
);

-- ============================================
-- TABELA: PRODUTO
-- ============================================
CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo_produto ENUM('Instrumento', 'Partitura') NOT NULL,
    marca_ou_compositor VARCHAR(100),
    preco DECIMAL(10,2) NOT NULL,
    quantidade_disponivel INT NOT NULL DEFAULT 0,
    descricao TEXT
);

-- ============================================
-- TABELA: VENDA
-- ============================================
CREATE TABLE venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_venda DATE DEFAULT (CURRENT_DATE),
    valor_total DECIMAL(10,2) NOT NULL,
    forma_pagamento ENUM('Dinheiro', 'PIX', 'Cartão Débito', 'Cartão Crédito', 'Boleto') NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno) ON DELETE RESTRICT
);

-- ============================================
-- TABELA: ITEM_VENDA (Associativa)
-- ============================================
CREATE TABLE item_venda (
    id_item_venda INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto) ON DELETE RESTRICT
);

-- ============================================
-- FIM DO SCRIPT DDL
-- ============================================