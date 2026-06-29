<div align="center">

# 🗄️ Oracle APEX | Banco de Dados

![Oracle](https://img.shields.io/badge/Oracle-F80000?style=for-the-badge&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Oracle APEX](https://img.shields.io/badge/Oracle%20APEX-F80000?style=for-the-badge&logo=oracle&logoColor=white)

Repositório criado para documentar os conhecimentos adquiridos durante o curso de **Banco de Dados Oracle**, realizado na **FATEC**, utilizando a plataforma **Oracle APEX 26.1**.

</div>

---

## 📌 Sobre o Projeto

O curso foi estruturado em torno de um sistema de banco de dados para um **restaurante**, com tabelas relacionadas a clientes, cardápio, pedidos, garçons, categorias e formas de pagamento. As atividades práticas envolveram desde consultas simples até subconsultas, funções de agregação e manipulação de dados.

O curso também incluiu um **projeto final individual**: a modelagem e implementação de um sistema de gerenciamento de cursos extracurriculares da FATEC.

---

## 🗂️ Estrutura do Repositório

```
📁 oracle-banco-de-dados/
├── 📄 README.md
├── 📄 certificate.pdf
├── 📁 exercicios/
│   └── 📄 exercicios.pdf        ← Os 36 exercícios práticos resolvidos
└── 📁 projeto-final/
    ├── 📄 modelo-fisico.sql      ← DDL e DML do sistema acadêmico
    └── 📄 modelos.pdf            ← Modelos conceitual e lógico
```

---

## 🏗️ Banco de Dados do Restaurante

Todas as atividades foram realizadas sobre o seguinte esquema:

| Tabela | Descrição |
|--------|-----------|
| `cliente` | Dados cadastrais dos clientes (nome, CPF, e-mail, status) |
| `categoria` | Categorias dos itens do cardápio (Lanches, Bebidas, Doces etc.) |
| `cardapio` | Itens disponíveis, com nome, preço e categoria |
| `formaPagamento` | Formas de pagamento aceitas (Débito, Crédito, Dinheiro, PIX) |
| `garcom` | Dados dos garçons (nome, data de nascimento, horário de trabalho) |
| `pedido` | Pedidos realizados, com data, valor total e número de pessoas |
| `itempedido` | Itens consumidos em cada pedido, com quantidade e valores |

---

## 📝 Lista de Exercícios

Os exercícios cobriram os principais comandos SQL: `SELECT`, `INSERT`, `UPDATE`, `WHERE`, `ORDER BY`, `GROUP BY`, `JOIN`, subconsultas com `NOT IN`, funções de agregação (`COUNT`, `SUM`, `AVG`, `MAX`) e expressões condicionais com `CASE WHEN`.

### 🔍 Consultas Simples (SELECT)

```sql
-- 1. Exibir todos os dados dos clientes
SELECT * FROM cliente;

-- 2. Exibir todos os dados das formas de pagamento
SELECT * FROM formaPagamento;

-- 3. Exibir todos os dados das categorias
SELECT * FROM categoria;

-- 21. Exibir nome e e-mail de todos os clientes, ordenados por nome
SELECT cli_nome, cli_email FROM cliente ORDER BY cli_nome;

-- 22. Exibir nome e e-mail dos clientes que possuem e-mail do Gmail
SELECT cli_nome AS Nome, cli_email AS Email
FROM cliente WHERE cli_email LIKE '%@gmail.com';

-- 23. Exibir o nome dos clientes que não possuem e-mail
SELECT cli_nome AS Nome
FROM cliente WHERE cli_email IS NULL;

-- 24. Exibir o status e o nome de cada cliente
SELECT cli_nome AS Nome, cli_status AS Status FROM cliente;

-- 28. Exibir o código, nome e preço de todos os itens do cardápio
SELECT car_codigo AS codigo, car_nome AS nome, car_preco AS preco
FROM cardapio;

-- 30. Exibir as formas de pagamento utilizadas pelo restaurante
SELECT fpg_nome AS "Formas de Pagamento" FROM formapagamento;

-- 32. Exibir os lanches que iniciam com a letra "X"
SELECT car_nome AS "Lanches que começam coma letra X"
FROM cardapio WHERE car_nome LIKE 'X%';

-- 33. Exibir os itens do cardápio que possuem "queijo" no nome
SELECT car_nome AS "Salgados que possuem a palavra queijo no nome"
FROM cardapio WHERE car_nome LIKE '%Queijo%';

-- 34. Exibir os itens da categoria Doces com preço abaixo de R$ 50,00
SELECT car_nome AS "Doces por menos de R$ 50,00"
FROM cardapio WHERE cat_codigo = '104' AND car_preco < 50;
```

### 🔗 Consultas com JOIN

```sql
-- 4. Exibir itens do cardápio (código, nome, preço e categoria),
--    ordenados por categoria e nome
SELECT car_codigo, car_nome, car_preco, cat_nome
FROM cardapio, categoria
WHERE cardapio.cat_codigo = categoria.cat_codigo
ORDER BY cardapio.cat_codigo, cardapio.car_nome;

-- 5. Exibir os pedidos do cliente "Fulano de Tal"
SELECT ped_numero, ped_data, ped_valortotal, ped_numeroPessoas,
       cli_nome, fpg_nome
FROM pedido, cliente, formaPagamento
WHERE cliente.cli_nome LIKE '%Fulano de Tal'
AND pedido.cli_codigo = cliente.cli_codigo
AND pedido.fpg_codigo = formaPagamento.fpg_codigo;

-- 11. Exibir a quantidade de itens consumidos em cada pedido
SELECT ped_numero, itm_quantidade FROM itempedido;

-- 12. Exibir os itens já consumidos pela cliente "Marcia"
SELECT cli_nome, car_nome, itm_quantidade
FROM cliente, pedido, itempedido, cardapio
WHERE cliente.cli_codigo = pedido.cli_codigo
AND pedido.ped_numero = itempedido.ped_numero
AND itempedido.car_codigo = cardapio.car_codigo
AND cli_nome LIKE '%Fulano de Tal%';

-- 18. Exibir o(s) nome(s) dos garçons que já atenderam o cliente "Mevio"
SELECT DISTINCT garcom.gar_nome, itempedido.ped_numero
FROM garcom, itempedido, cliente, pedido
WHERE garcom.gar_codigo = itempedido.gar_codigo
AND pedido.cli_codigo = cliente.cli_codigo
AND itempedido.ped_numero = pedido.ped_numero
AND cliente.cli_nome LIKE 'Mevio%';

-- 29. Exibir categoria, código, nome e preço de todos os itens do cardápio
SELECT cat_nome AS categoria, car_codigo AS codigo,
       car_nome AS nome, car_preco AS preco
FROM cardapio, categoria
WHERE cardapio.cat_codigo = categoria.cat_codigo;
```

### 📊 Funções de Agregação (COUNT, SUM, AVG, MAX)

```sql
-- 9. Exibir o número do pedido, quantidade de pessoas, valor total e valor por pessoa
SELECT ped_numero, ped_numeroPessoas, ped_valorTotal,
       (ped_valorTotal / ped_numeroPessoas) AS valorPorPessoa
FROM pedido;

-- 10. Exibir a quantidade de itens do cardápio por categoria
SELECT cat_nome, COUNT(*) AS total_itens
FROM cardapio, categoria
WHERE categoria.cat_codigo = cardapio.cat_codigo
GROUP BY cat_nome;

-- 19. Qual foi o valor do maior pedido?
SELECT max(ped_valortotal) AS "Pedido de Maior Valor" FROM pedido;

-- 25. Quantos clientes estão ativos?
SELECT count(*) FROM cliente WHERE cli_status = 'A';

-- 26. Quantos clientes estão inativos?
SELECT count(*) FROM cliente WHERE cli_status = 'I';

-- 27. Exibir a quantidade de clientes por status (usando CASE WHEN)
SELECT
  COUNT(CASE WHEN cli_status = 'A' THEN 1 END) AS ativo,
  COUNT(CASE WHEN cli_status = 'I' THEN 1 END) AS inativo
FROM cliente;

-- 31. Exibir a quantidade total de clientes do restaurante
SELECT count(*) AS "Quantidade de Clientes" FROM cliente;

-- 36. Exibir a média mensal de faturamento durante o ano de 2026
SELECT ROUND(avg(ped_valortotal)/12, 2)
  AS "Media mensal de faturamento durante o ano de 2026"
FROM pedido WHERE ped_data BETWEEN '01-01-2026' AND '12-31-2026';
```

### 💰 Faturamento e Relatórios

```sql
-- 15. Exibir o faturamento do mês de abril/2026
SELECT sum(ped_valortotal) AS "Faturamento Abril"
FROM pedido
WHERE ped_data BETWEEN '04-01-2026' AND '05-30-2026';

-- 16. Faturamento de abril/2026 organizado por forma de pagamento
SELECT ped_valortotal, fpg_nome, formapagamento.fpg_codigo
  AS "Faturamento de Abril Organizado por Forma de Pagamento"
FROM pedido, formapagamento
WHERE formapagamento.fpg_codigo = pedido.fpg_codigo
AND ped_data BETWEEN '04-01-2026' AND '04-30-2026'
ORDER BY formapagamento.fpg_codigo;

-- 17. Faturamento de abril/2026 organizado por categoria
SELECT ped_valortotal, cat_nome, categoria.cat_codigo
  AS "Faturamento de Abril Organizado por Categoria"
FROM pedido, itempedido, cardapio, categoria
WHERE pedido.ped_numero = itempedido.ped_numero
AND cardapio.car_codigo = itempedido.car_codigo
AND categoria.cat_codigo = cardapio.cat_codigo
AND pedido.ped_data BETWEEN '04-01-2026' AND '04-30-2026'
ORDER BY categoria.cat_codigo;
```

### 🔎 Subconsultas (NOT IN / Subquery)

```sql
-- 13. Exibir a categoria dos itens que nunca foram vendidos
SELECT cat_nome, car_nome
FROM categoria, cardapio
WHERE categoria.cat_codigo = cardapio.cat_codigo
AND cardapio.car_codigo
NOT IN (SELECT car_codigo FROM itempedido WHERE car_codigo IS NOT NULL);

-- 14. Exibir o nome dos clientes que nunca pediram "Guloseimas"
SELECT cli_nome AS "Clientes que nunca pediram guloseimas"
FROM cliente WHERE cli_codigo NOT IN
  ( SELECT cli_codigo
    FROM pedido, itempedido, cardapio, categoria
    WHERE pedido.ped_numero = itempedido.ped_numero
    AND cardapio.car_codigo = itempedido.car_codigo
    AND categoria.cat_codigo = cardapio.cat_codigo
    AND cat_nome = 'Guloseimas'
  );

-- 20. Exibir clientes com pedidos acima da média do cliente "Mevio"
SELECT cliente.cli_nome
  AS Nome, cliente.cli_telefone
  AS Numero, pedido.ped_data
  AS "Data do Pedido", garcom.gar_horatrabalho
  AS "Hora do Pedido", itempedido.itm_numero
  AS "Numero do Item", cardapio.car_codigo
  AS "Codigo do Item no Cardapio", cardapio.car_nome
  AS "Nome do Item no Cardapio", itempedido.itm_quantidade
  AS "Quantidade Itens", itempedido.itm_valorunitario
  AS "Valor Unitario", itempedido.itm_valortotal
  AS "Valor Total"
FROM itempedido, cardapio, garcom, cliente, pedido
WHERE cliente.cli_codigo = pedido.cli_codigo
AND pedido.ped_numero = itempedido.ped_numero
AND itempedido.car_codigo = cardapio.car_codigo
AND garcom.gar_codigo = itempedido.gar_codigo
AND pedido.ped_valortotal > (SELECT avg(pedido.ped_valortotal)
  FROM pedido, cliente
  WHERE cliente.cli_codigo = pedido.cli_codigo
  AND cliente.cli_nome LIKE 'Mevio%');

-- 35. Exibir a categoria dos itens que nunca foram vendidos
SELECT cat_nome, car_nome
FROM categoria, cardapio
WHERE categoria.cat_codigo = cardapio.cat_codigo
AND cardapio.car_codigo NOT IN
  (SELECT car_codigo FROM itempedido WHERE car_codigo IS NOT NULL);
```

### ✏️ Manipulação de Dados (INSERT e UPDATE)

```sql
-- 6. Alterar a descrição da categoria "Massas" para "Guloseimas"
UPDATE categoria SET cat_nome = 'Guloseimas' WHERE cat_nome = 'Massas';

-- 7. Adicionar a categoria "Massas"
INSERT INTO categoria (cat_codigo, cat_nome) VALUES (106, 'Massas');

-- 8. Adicionar o garçom Mário
INSERT INTO garcom (gar_codigo, gar_nome, gar_dataNascimento, gar_horaTrabalho)
VALUES (404, 'Mario', '01/01/2001', '23h - 6h');
```

---

## 🎓 Projeto Final — Sistema de Gerenciamento de Cursos Extracurriculares da FATEC

O projeto final consistiu na modelagem completa e implementação de um sistema de banco de dados para gerenciar cursos extracurriculares, do modelo conceitual até o modelo físico em SQL.

### Entidades e Relacionamentos

| Entidade | Atributos Principais |
|----------|---------------------|
| `aluno` | cpf_aluno (PK), nome, e-mail, endereço, RA, telefone |
| `professor` | ra_professor (PK), nome, e-mail |
| `sala` | numero_sala (PK), capacidade, andar |
| `curso` | codigo_curso (PK), matéria, carga horária, vagas, datas, FK professor, FK sala |
| `matricula` | numero_matricula (PK), data, hora, FK aluno, FK curso |

### Modelo Físico (DDL)

```sql
-- Tabela Aluno
CREATE TABLE aluno (
  cpf_aluno    VARCHAR(14)  PRIMARY KEY,
  nome_aluno   VARCHAR(100) NOT NULL,
  email_aluno  VARCHAR(100),
  endereco_aluno VARCHAR(255),
  ra_aluno     VARCHAR(20)  UNIQUE NOT NULL,
  telefone_aluno VARCHAR(20)
);

-- Tabela Professor
CREATE TABLE professor (
  ra_professor   VARCHAR(20)  PRIMARY KEY,
  nome_professor VARCHAR(100) NOT NULL,
  email_professor VARCHAR(100)
);

-- Tabela Sala
CREATE TABLE sala (
  numero_sala    INT PRIMARY KEY,
  capacidade_sala INT NOT NULL,
  andar_sala     INT NOT NULL
);

-- Tabela Curso
CREATE TABLE curso (
  codigo_curso      INT PRIMARY KEY,
  vagas_min         INT NOT NULL,
  materia           VARCHAR(100) NOT NULL,
  vagas_max         INT NOT NULL,
  carga_horaria     INT NOT NULL,
  data_hora         DATETIME,
  local             VARCHAR(100),
  data_inicio       DATE,
  data_fim          DATE,
  vagas_disponiveis INT NOT NULL,
  ra_professor      VARCHAR(20) NOT NULL,
  numero_sala       INT NOT NULL,
  FOREIGN KEY (ra_professor) REFERENCES professor(ra_professor),
  FOREIGN KEY (numero_sala)  REFERENCES sala(numero_sala)
);

-- Tabela Matrícula
CREATE TABLE matricula (
  numero_matricula INT PRIMARY KEY,
  data_matricula   DATE NOT NULL,
  hora_matricula   TIME NOT NULL,
  cpf_aluno        VARCHAR(14) NOT NULL,
  codigo_curso     INT NOT NULL,
  FOREIGN KEY (cpf_aluno)    REFERENCES aluno(cpf_aluno),
  FOREIGN KEY (codigo_curso) REFERENCES curso(codigo_curso)
);
```

### Dados de Exemplo (DML)

```sql
-- Alunos
INSERT INTO aluno (cpf_aluno, nome_aluno, email_aluno, endereco_aluno, ra_aluno, telefone_aluno) VALUES
('111.222.333-44', 'Ana Silva',    'ana.silva@email.com',    'Rua Flores, 123',        'RA2026001', '(11) 99999-1111'),
('222.333.444-55', 'Bruno Costa',  'bruno.costa@email.com',  'Av. Central, 456',       'RA2026002', '(11) 99999-2222'),
('333.444.555-66', 'Carlos Souza', 'carlos.souza@email.com', 'Rua das Palmeiras, 789', 'RA2026003', '(11) 99999-3333');

-- Professores
INSERT INTO professor (ra_professor, nome_professor, email_professor) VALUES
('PROF202601', 'Dr. Roberto Almeida', 'roberto.almeida@universidade.com'),
('PROF202602', 'Dra. Maria Mendes',   'maria.mendes@universidade.com');

-- Salas
INSERT INTO sala (numero_sala, capacidade_sala, andar_sala) VALUES
(101, 40, 1), (102, 35, 1), (201, 50, 2);

-- Cursos
INSERT INTO curso (codigo_curso, vagas_min, materia, vagas_max, carga_horaria,
                   data_hora, local, data_inicio, data_fim, vagas_disponiveis,
                   ra_professor, numero_sala) VALUES
(10, 10, 'Banco de Dados I',                40, 80, '2026-08-03 19:00:00', 'Bloco A', '2026-08-03', '2026-12-10', 38, 'PROF202601', 101),
(20, 15, 'Programação Orientada a Objetos', 35, 80, '2026-08-04 19:00:00', 'Bloco A', '2026-08-04', '2026-12-11', 34, 'PROF202602', 102);

-- Matrículas
INSERT INTO matricula (numero_matricula, data_matricula, hora_matricula, cpf_aluno, codigo_curso) VALUES
(1001, '2026-07-10', '14:30:00', '111.222.333-44', 10),
(1002, '2026-07-11', '09:15:00', '222.333.444-55', 10),
(1003, '2026-07-12', '16:45:00', '333.444.555-66', 20);
```

---

## ⚡ Conceitos Praticados

| Conceito | Comandos Utilizados |
|----------|---------------------|
| Consulta de dados | `SELECT`, `FROM`, `WHERE`, `ORDER BY` |
| Filtragem de texto | `LIKE`, `IS NULL`, `IS NOT NULL` |
| Junção de tabelas | `JOIN` implícito via `WHERE` |
| Agrupamento | `GROUP BY`, `COUNT`, `SUM`, `AVG`, `MAX` |
| Lógica condicional | `CASE WHEN ... THEN ... END` |
| Subconsultas | `NOT IN (SELECT ...)` |
| Inserção de dados | `INSERT INTO ... VALUES` |
| Atualização de dados | `UPDATE ... SET ... WHERE` |
| Criação de tabelas | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY` |
| Aliases | `AS` para renomear colunas e resultados |

---

<div align="center">

## 🏆 Certificado de Conclusão

![Certificado Oracle BD](certificate.pdf)

**Rafael Arão Queiroz** — *Curso Banco de Dados Oracle*  
18/03/2026 a 24/06/2026 · 32 horas · FATEC Santana de Parnaíba

</div>
