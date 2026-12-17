-- ==========================================
-- PROJETO: APLICATIVO MOVEPLUS
-- ARQUIVO: script-dml.sql
-- ==========================================

USE aplicativo_moveplus;

-- ==========================================
-- CENARIO 1: CADASTRO DOS PASSAGEIROS
-- ==========================================
-- O MOVEPLUS esta iniciando suas atividades em Santa Cruz
-- e recebeu seus primeiros usuarios interessados em utilizar
-- o servico de transporte. Para que possam solicitar corridas,
-- cinco passageiros realizaram seus cadastros no aplicativo,
-- informando nome, CPF, telefone, email e data de nascimento.

INSERT INTO passageiros
(nome, cpf, telefone, email, data_nascimento)
VALUES
('Jose Silva', '666.666.666-66', '84991111111', 'jose@email.com', '1990-04-15'),
('Maria Oliveira', '777.777.777-77', '84992222222', 'maria@email.com', '1995-08-20'),
('Ana Costa', '888.888.888-88', '84993333333', 'ana@email.com', '1998-02-10'),
('Pedro Almeida', '999.999.999-99', '84994444444', 'pedro@email.com', '1988-06-25'),
('Juliana Ferreira', '123.456.789-10', '84995555555', 'juliana@email.com', '2000-12-05');


-- ==========================================
-- CENARIO 2: FORMAS DE PAGAMENTO
-- ==========================================
-- Pensando em oferecer praticidade aos passageiros, o MOVEPLUS
-- disponibilizou diferentes formas de pagamento. Os usuarios
-- podem escolher entre cartao de credito, cartao de debito,
-- PIX, dinheiro ou carteira digital. Cada modalidade possui
-- uma taxa especifica, permitindo que o sistema organize
-- corretamente os pagamentos das corridas.

INSERT INTO formas_pagamento
(descricao, tipo, ativo, taxa)
VALUES
('Cartao de Credito', 'Cartao', TRUE, 2.50),
('Cartao de Debito', 'Cartao', TRUE, 1.50),
('PIX', 'Digital', TRUE, 0.00),
('Dinheiro', 'Presencial', TRUE, 0.00),
('Carteira Digital', 'Digital', TRUE, 1.00);


-- ==========================================
-- CENARIO 3: CADASTRO DOS ENDERECOS
-- ==========================================
-- Para que os motoristas consigam localizar os passageiros
-- e encontrar seus destinos, o aplicativo precisa armazenar
-- os enderecos utilizados nas viagens. Foram cadastrados
-- diferentes locais de Santa Cruz, incluindo ruas e avenidas
-- de bairros como Centro, Paraiso, Maracuja e DNER.
-- Essas informacoes serao utilizadas na solicitacao das corridas.

INSERT INTO enderecos
(rua, numero, bairro, cidade, cep)
VALUES
('Rua das Flores', '100', 'Centro', 'Santa Cruz', '59200-000'),
('Avenida Principal', '250', 'Paraiso', 'Santa Cruz', '59200-001'),
('Rua Nova', '45', 'Maracuja', 'Santa Cruz', '59200-002'),
('Rua da Paz', '300', 'DNER', 'Santa Cruz', '59200-003'),
('Avenida Brasil', '500', 'Centro', 'Santa Cruz', '59200-004'),
('Rua Esperanca', '80', 'Conjunto Conego Monte', 'Santa Cruz', '59200-005'),
('Rua Sao Jose', '120', 'Centro', 'Santa Cruz', '59200-006'),
('Rua do Comercio', '75', 'Paraiso', 'Santa Cruz', '59200-007'),
('Avenida Rio Branco', '210', 'DNER', 'Santa Cruz', '59200-008'),
('Rua da Liberdade', '90', 'Maracuja', 'Santa Cruz', '59200-009');


-- ==========================================
-- CENARIO 4: CADASTRO DOS MOTORISTAS
-- ==========================================
-- Com o aumento da procura pelo servico, o MOVEPLUS iniciou
-- o cadastro de motoristas interessados em trabalhar na plataforma.
-- Para garantir a identificacao dos profissionais, foram
-- registrados seus nomes, CPFs, numeros de CNH, telefones
-- e datas de cadastro. Assim, eles poderao ser associados
-- aos veiculos e as corridas realizadas pelo aplicativo.

INSERT INTO motoristas
(nome, cpf, cnh, telefone, data_cadastro)
VALUES
('Carlos Eduardo', '111.111.111-11', 'CNH10001', '84990000001', '2026-11-02'),
('Roberto Santos', '222.222.222-22', 'CNH10002', '84990000002', '2026-11-03'),
('Marcos Oliveira', '333.333.333-33', 'CNH10003', '84990000003', '2026-11-04'),
('Anderson Lima', '444.444.444-44', 'CNH10004', '84990000004', '2026-11-05'),
('Felipe Souza', '555.555.555-55', 'CNH10005', '84990000005', '2026-11-06');


-- ==========================================
-- CENARIO 5: CADASTRO DOS VEICULOS
-- ==========================================
-- Depois de cadastrar os motoristas, o MOVEPLUS precisa
-- registrar os veiculos que serao utilizados no transporte.
-- Cada motorista informou o modelo, a marca, a placa e o ano
-- de fabricacao do seu automovel. O sistema relacionou cada
-- veiculo ao seu respectivo motorista, facilitando a
-- identificacao dos carros durante as corridas.

INSERT INTO veiculos
(modelo, marca, placa, ano, id_motorista)
VALUES
('Onix', 'Chevrolet', 'ABC1D23', 2022, 1),
('HB20', 'Hyundai', 'DEF4G56', 2023, 2),
('Gol', 'Volkswagen', 'GHI7J89', 2021, 3),
('Argo', 'Fiat', 'KLM1N23', 2022, 4),
('Corolla', 'Toyota', 'OPQ4R56', 2024, 5);


-- ==========================================
-- CENARIO 6: REGISTRO DAS CORRIDAS
-- ==========================================
-- Com passageiros e motoristas cadastrados, o MOVEPLUS
-- comecou a registrar suas primeiras viagens em Santa Cruz.
-- Cada passageiro solicitou uma corrida, informando o local
-- de origem e o destino desejado. O sistema registrou o
-- motorista responsavel, a data, o horario, o valor e o
-- status de cada viagem. Todas as cinco corridas foram
-- realizadas e concluidas com sucesso.

INSERT INTO corridas
(id_passageiro, id_motorista, id_origem, id_destino,
 data_hora, valor, status)
VALUES
(1, 1, 1, 2, '2026-11-10 08:00:00', 15.00, 'Concluida'),
(2, 2, 3, 4, '2026-11-10 09:30:00', 20.00, 'Concluida'),
(3, 3, 5, 6, '2026-11-10 11:00:00', 12.50, 'Concluida'),
(4, 4, 7, 8, '2026-11-10 14:00:00', 18.00, 'Concluida'),
(5, 5, 9, 10, '2026-11-10 16:30:00', 25.00, 'Concluida');


-- ==========================================
-- CENARIO 7: REGISTRO DOS PAGAMENTOS
-- ==========================================
-- Ao finalizar as viagens, os passageiros precisaram realizar
-- os pagamentos correspondentes. O sistema registrou o valor,
-- a data, o horario e a forma de pagamento escolhida por
-- cada usuario. Todos os pagamentos foram aprovados,
-- permitindo que o MOVEPLUS acompanhasse as transacoes
-- financeiras realizadas durante as corridas.

INSERT INTO pagamentos
(id_corrida, id_forma, valor, data_pagamento, status)
VALUES
(1, 1, 15.00, '2026-11-10 08:30:00', 'Aprovado'),
(2, 3, 20.00, '2026-11-10 10:00:00', 'Aprovado'),
(3, 4, 12.50, '2026-11-10 11:30:00', 'Aprovado'),
(4, 2, 18.00, '2026-11-10 14:30:00', 'Aprovado'),
(5, 5, 25.00, '2026-11-10 17:00:00', 'Aprovado');


-- ==========================================
-- CENARIO 8: REGISTRO DAS AVALIACOES
-- ==========================================
-- Para conhecer a opiniao dos usuarios e melhorar a qualidade
-- do servico, o MOVEPLUS disponibilizou um sistema de avaliacoes.
-- Depois de cada viagem, os passageiros puderam avaliar os
-- motoristas com notas de 1 a 5 e deixar comentarios sobre
-- o atendimento recebido. Essas avaliacoes ajudam a plataforma
-- a acompanhar a satisfacao dos passageiros.

INSERT INTO avaliacoes
(id_corrida, id_passageiro, id_motorista,
 nota, comentario, data_avaliacao)
VALUES
(1, 1, 1, 5, 'Motorista educado e chegou no horario combinado.', '2026-11-10'),
(2, 2, 2, 5, 'Viagem tranquila e atendimento excelente.', '2026-11-10'),
(3, 3, 3, 4, 'Boa experiencia, motorista dirigiu com cuidado.', '2026-11-10'),
(4, 4, 4, 5, 'Excelente atendimento e viagem confortavel.', '2026-11-10'),
(5, 5, 5, 'Motorista atencioso e percurso realizado rapidamente.', '2026-11-10');


-- ==========================================
-- CENARIO 9: ATUALIZACAO DE DADOS (UPDATE)
-- ==========================================
-- Depois de algum tempo de funcionamento, o MOVEPLUS
-- identificou a necessidade de atualizar algumas
-- informacoes cadastradas no sistema. Um passageiro
-- informou um novo telefone para contato, a taxa do
-- cartao de credito foi reajustada e um motorista
-- atualizou seu numero de telefone. Para manter os
-- registros corretos, foram realizadas as seguintes
-- atualizacoes no banco de dados.

-- Atualizando o telefone de um passageiro.
UPDATE passageiros
SET telefone = '84996666666'
WHERE cpf = '666.666.666-66';

-- Atualizando a taxa da forma de pagamento
-- cartao de credito.
UPDATE formas_pagamento
SET taxa = 3.00
WHERE descricao = 'Cartao de Credito';

-- Atualizando o telefone de um motorista.
UPDATE motoristas
SET telefone = '84997777777'
WHERE cpf = '111.111.111-11';

-- Atualizando a placa de um veiculo.
UPDATE veiculos
SET placa = 'XYZ9A87'
WHERE id_motorista = 1;

-- Atualizando o comentario de uma avaliacao.
UPDATE avaliacoes
SET comentario = 'Motorista muito atencioso e viagem excelente.'
WHERE id_corrida = 1;


-- ==========================================
-- CENARIO 10: EXCLUSAO DE REGISTROS (DELETE)
-- ==========================================
-- Durante uma verificacao no banco de dados, a equipe
-- do MOVEPLUS percebeu que algumas avaliacoes haviam
-- sido registradas incorretamente durante os testes
-- iniciais do aplicativo. Para manter a organizacao
-- e a confiabilidade das informacoes, foi necessario
-- excluir esses registros de avaliacao. Dessa forma,
-- apenas as avaliacoes validas permanecerao armazenadas
-- no sistema.

-- Excluindo a avaliacao da quarta corrida.
DELETE FROM avaliacoes
WHERE id_corrida = 4;

-- Excluindo a avaliacao da quinta corrida.
DELETE FROM avaliacoes
WHERE id_corrida = 5;
