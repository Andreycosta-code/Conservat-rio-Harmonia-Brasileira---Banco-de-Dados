# Conservatório Harmonia Brasileira - Banco de Dados

# Descrição do Projeto

Sistema de gerenciamento de banco de dados para o Conservatório de Música Popular Brasileira "Harmonia Brasileira", desenvolvido utilizando SQL (MySQL/MariaDB). O sistema gerencia todo o ciclo acadêmico e administrativo do conservatório, incluindo alunos, professores, turmas, matrículas, frequências, mensalidades e vendas de produtos musicais.

---

# Objetivos

- Implementar banco de dados relacional completo e normalizado (1FN, 2FN, 3FN)
- Aplicar conceitos de integridade referencial e constraints
- Desenvolver scripts SQL para criação, manipulação e consulta de dados
- Garantir controle eficiente de processos acadêmicos e financeiros

---

# Estrutura dos Arquivos

```
conservatorio-harmonia-brasileira/
│
├── 01_DDL_Criacao_Tabelas.sql      # Criação do banco e tabelas (CREATE)
├── 02_DML_Insert_Dados.sql         # Inserção de dados (INSERT)
├── 03_DML_Consultas_Select.sql     # Consultas variadas (SELECT)
├── 04_DML_Update_Delete.sql        # Atualizações e exclusões (UPDATE/DELETE)
└── README.md                        # Esta documentação
```

---

#Modelo de Dados

# Entidades Principais

1. **ALUNO** - Estudantes matriculados
2. **PROFESSOR** - Docentes do conservatório
3. **INSTRUMENTO** - Instrumentos musicais ensinados
4. **DISCIPLINA** - Cursos oferecidos
5. **SALA** - Espaços físicos para aulas
6. **TURMA** - Agrupamentos de alunos por disciplina
7. **PRODUTO** - Instrumentos e partituras à venda
8. **VENDA** - Transações de vendas

# Entidades Associativas

- **PROFESSOR_INSTRUMENTO** - Relacionamento N:N entre professores e instrumentos
- **MATRICULA** - Vínculo aluno-turma
- **FREQUENCIA** - Registro de presença
- **MENSALIDADE** - Cobranças mensais
- **PAGAMENTO** - Pagamentos recebidos
- **ITEM_VENDA** - Itens de cada venda

---

# Como Executar

### Pré-requisitos

- MySQL 8.0+ ou MariaDB 10.5+
- MySQL Workbench, DBeaver, ou cliente SQL de sua preferência

### Passos de Instalação

1. **Criar o banco de dados e tabelas:**
   ```bash
   mysql -u seu_usuario -p < 01_DDL_Criacao_Tabelas.sql
   ```

2. **Popular o banco com dados iniciais:**
   ```bash
   mysql -u seu_usuario -p conservatorio_harmonia_brasileira < 02_DML_Insert_Dados.sql
   ```

3. **Executar consultas de teste:**
   ```bash
   mysql -u seu_usuario -p conservatorio_harmonia_brasileira < 03_DML_Consultas_Select.sql
   ```

4. **Testar atualizações e exclusões:**
   ```bash
   mysql -u seu_usuario -p conservatorio_harmonia_brasileira < 04_DML_Update_Delete.sql
   ```

### Execução via MySQL Workbench

1. Abra o MySQL Workbench
2. Conecte-se ao servidor MySQL
3. Abra cada arquivo `.sql` na ordem indicada
4. Execute os scripts (botão ⚡ ou Ctrl+Shift+Enter)

---

## Consultas Disponíveis

### 1. Alunos com Turmas e Professores
Visualiza todos os alunos ativos, suas turmas, disciplinas e professores.

**Técnicas:** INNER JOIN, ORDER BY

### 2. Relatório de Inadimplência
Identifica mensalidades atrasadas ou pendentes com cálculo de dias de atraso.

**Técnicas:** JOIN, WHERE com múltiplas condições, DATEDIFF, ORDER BY

### 3. Top 5 Produtos Mais Vendidos
Análise de vendas para gestão de estoque e compras.

**Técnicas:** JOIN, GROUP BY, COUNT, SUM, ORDER BY, LIMIT

### 4. Grade Horária por Dia
Visualização completa da ocupação de salas e organização de horários.

**Técnicas:** JOIN, WHERE, ORDER BY com FIELD

### 5. Relatório de Frequência
Acompanhamento de assiduidade dos alunos com percentuais.

**Técnicas:** JOIN, GROUP BY, CASE, COUNT, cálculos percentuais, HAVING

---

## Operações de Atualização

### UPDATE 1: Atualizar Status de Mensalidades Atrasadas
Identifica mensalidades vencidas e atualiza automaticamente o status.

### UPDATE 2: Reposição de Estoque
Incrementa quantidade de produtos com estoque baixo.

### UPDATE 3: Atualizar Dados de Contato
Permite atualização de telefone e email de alunos.

### UPDATE 4: Encerrar Turmas Vazias
Cancela turmas que não alcançaram o número mínimo de alunos.

---

## Operações de Exclusão

### DELETE 1: Remover Frequências de Matrículas Canceladas
Limpeza de dados históricos não mais necessários.

### DELETE 2: Remover Produtos Descontinuados
Exclui produtos com estoque zero que nunca foram vendidos.

### DELETE 3: Remover Matrículas Duplicadas
Prevenção e correção de duplicatas no sistema.

### DELETE 4: Remover Pagamentos de Teste
Limpeza de registros de simulação ou testes.

---

## Integridade Referencial

O banco implementa **integridade referencial** através de:

- **FOREIGN KEYS** com `ON DELETE CASCADE` para dados dependentes
- **FOREIGN KEYS** com `ON DELETE RESTRICT` para dados críticos
- **UNIQUE CONSTRAINTS** (CPF, código de turma, etc.)
- **CHECK CONSTRAINTS** (mês entre 1-12, valores positivos)
- **ENUM** para campos com valores predefinidos

---

## Dados de Exemplo

O script de inserção inclui:

- ✅ 10 alunos (com responsáveis financeiros quando menores de idade)
- ✅ 5 professores
- ✅ 6 instrumentos (Violão, Cavaquinho, Pandeiro, Atabaque, Flauta, Canto)
- ✅ 10 disciplinas (níveis iniciante, intermediário e avançado)
- ✅ 5 salas com diferentes capacidades
- ✅ 7 turmas ativas
- ✅ 10 matrículas
- ✅ 10 registros de frequência
- ✅ 10 mensalidades
- ✅ 5 pagamentos
- ✅ 8 produtos (instrumentos e partituras)
- ✅ 5 vendas com múltiplos itens

---

## Tecnologias Utilizadas

- **MySQL 8.0+** / **MariaDB 10.5+**
- **SQL (DDL e DML)**
- **MySQL Workbench** (desenvolvimento e testes)

---

## Normalização

O modelo de dados está normalizado até a **Terceira Forma Normal (3FN)**:

- ✅ **1FN:** Valores atômicos, sem grupos repetitivos
- ✅ **2FN:** Sem dependências parciais da chave primária
- ✅ **3FN:** Sem dependências transitivas entre atributos não-chave

---

## Autor

**Projeto desenvolvido para:** Experiência Prática 4 - Modelagem de Banco de Dados

**Instituição:** Universidade Positivo

**Minimundo:** Conservatório de Música Popular Brasileira "Harmonia Brasileira"

---

## Licença

Este projeto foi desenvolvido para fins educacionais como parte do curso de Modelagem de Banco de Dados e os dados nela colocados são totalmente ficticios.
