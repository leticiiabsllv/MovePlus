USE aplicativo_moveplus;

-- =====================================================
-- ETAPA 2A - INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)
-- =====================================================

-- 1. Consulta dos dados dos passageiros
SELECT *
FROM passageiros
WHERE id_passageiro = 1;

-- select serve para consultar e buscar dados de uma ou mais tabelas
-- from indica de qual tabela (ou tabelas) os dados devem ser lidos ou apagados
-- where serve para filtrar os registros de uma tabela com base em uma ou mais condições

-- 2. Consulta dos dados dos motoristas
SELECT *
FROM motoristas
WHERE id_motorista = 1;

-- 3. Consulta dos dados dos veículos
SELECT *
FROM veiculos
WHERE id_veiculo = 1;

-- 4. Consulta dos dados das corridas
SELECT *
FROM corridas
WHERE id_corrida = 1;

-- 5. Consulta dos dados dos pagamentos
SELECT *
FROM pagamentos
WHERE id_pagamento = 1;

-- 6. Consulta dos dados das avaliações
SELECT *
FROM avaliacoes
WHERE id_avaliacao = 1;

-- 7. Consulta dos passageiros cadastrados
SELECT *
FROM passageiros
WHERE id_passageiro = 2;

-- 8. Consulta dos motoristas cadastrados
SELECT *
FROM motoristas
WHERE id_motorista = 2;


-- =====================================================
-- ETAPA 2B - INVESTIGAÇÃO PARA EXCLUSÃO (DELETES)
-- =====================================================

-- 1. Verifica corridas canceladas
SELECT *
FROM corridas
WHERE status = 'Cancelada';

-- 2. Verifica pagamentos recusados
SELECT *
FROM pagamentos
WHERE status = 'Recusado';

-- 3. Verifica avaliações sem comentário
SELECT *
FROM avaliacoes
WHERE comentario IS NULL;


-- =====================================================
-- ETAPA 3 - RELATÓRIOS
-- =====================================================

-- RELATÓRIO 1: Dados completos das corridas

SELECT
    corridas.id_corrida,
    passageiros.nome AS passageiro,
    motoristas.nome AS motorista,
    origem.rua AS endereco_origem,
    destino.rua AS endereco_destino,
    corridas.data_hora,
    corridas.valor,
    corridas.status
FROM corridas
INNER JOIN passageiros
    ON corridas.id_passageiro = passageiros.id_passageiro
INNER JOIN motoristas
    ON corridas.id_motorista = motoristas.id_motorista
INNER JOIN enderecos AS origem
    ON corridas.id_origem = origem.id_endereco
INNER JOIN enderecos AS destino
    ON corridas.id_destino = destino.id_endereco
ORDER BY corridas.data_hora, passageiros.nome;

-- inner join combina linhas de duas ou mais tabelas retornando apenas 
-- os registros que têm correspondência em ambas com base em uma condição.
-- on usada dentro de outros comandos para definir condições de 
-- junção, escopo de permissões ou ações de chaves estrangeiras.
-- order by ordena os resultados de uma consulta SELECT de forma crescente.


-- RELATÓRIO 2: Passageiros que não realizaram corridas

SELECT
    passageiros.id_passageiro,
    passageiros.nome,
    passageiros.telefone,
    corridas.id_corrida
FROM passageiros
LEFT JOIN corridas
    ON passageiros.id_passageiro = corridas.id_passageiro
WHERE corridas.id_corrida IS NULL
ORDER BY passageiros.nome;

-- left join retorna todos os registros da tabela da 
-- esquerda e os registros correspondentes da tabela da direita.
-- is null serve para filtrar registros em que uma coluna não tem valor.


-- RELATÓRIO 3: Resumo de corridas por motorista

SELECT
    motoristas.id_motorista,
    motoristas.nome AS motorista,
    COUNT(corridas.id_corrida) AS quantidade_corridas,
    SUM(corridas.valor) AS valor_total,
    AVG(corridas.valor) AS valor_medio
FROM motoristas
INNER JOIN corridas
    ON motoristas.id_motorista = corridas.id_motorista
INNER JOIN pagamentos
    ON corridas.id_corrida = pagamentos.id_corrida
GROUP BY motoristas.id_motorista, motoristas.nome
ORDER BY valor_total DESC;

-- count é uma função de agregação usada dentro de 
-- um SELECT para contar linhas ou valores.
-- group by agrupa linhas com valores iguais em uma ou mais colunas.
-- as serve para criar um apelido (alias) temporário para uma coluna, 
-- expressão ou tabela apenas durante a execução daquela consulta. 
