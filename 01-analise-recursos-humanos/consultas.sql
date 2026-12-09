
-- ==================================================
-- PROJETO 01: ANALISE DE RECURSOS HUMANOS
-- Ferramenta: MySQL 8.0
-- ==================================================

USE aula04_agrupamento;

-- 1. Quantidade total de funcionarios
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios;

-- 2. Folha salarial total
SELECT SUM(salario) AS folha_salarial
FROM funcionarios;

-- 3. Media salarial geral
SELECT ROUND(AVG(salario), 2) AS media_salarial
FROM funcionarios;

-- 4. Quantidade de funcionarios por departamento
SELECT departamento, COUNT(*) AS quantidade
FROM funcionarios
GROUP BY departamento;

-- 5. Indicadores salariais por departamento
SELECT
    departamento,
    SUM(salario) AS folha_salarial,
    ROUND(AVG(salario), 2) AS media_salarial
FROM funcionarios
GROUP BY departamento;

-- 6. Maior e menor salario por departamento
SELECT
    departamento,
    MAX(salario) AS maior_salario,
    MIN(salario) AS menor_salario,
    ROUND(AVG(salario), 2) AS media_salarial
FROM funcionarios
GROUP BY departamento;

-- 7. Funcionarios com maiores salarios
SELECT nome, departamento, salario
FROM funcionarios
ORDER BY salario DESC;
