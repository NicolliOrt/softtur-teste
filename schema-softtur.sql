-- ============================================================
--  SoftTur - Schema simplificado para o teste técnico
--  Versão para candidatos (estrutura real, dados fictícios)
-- ============================================================

-- Pessoas (clientes, fornecedores, vendedores)
CREATE TABLE tbGerPessoas (
    idPessoa       INT           PRIMARY KEY IDENTITY(1,1),
    nmPessoa       NVARCHAR(150) NOT NULL,
    dsEmail        NVARCHAR(200) NULL,
    nrCPFCNPJ      NVARCHAR(20)  NULL,
    tpPessoa       CHAR(1)       NOT NULL CHECK (tpPessoa IN ('F','J')), -- F=Física, J=Jurídica
    flAtivo        BIT           NOT NULL DEFAULT 1,
    dtCadastro     DATETIME      NOT NULL DEFAULT GETDATE()
);

-- Pacotes turísticos
CREATE TABLE tbOpePacotes (
    idPacote       INT           PRIMARY KEY IDENTITY(1,1),
    nmPacote       NVARCHAR(200) NOT NULL,
    dsDescricao    NVARCHAR(MAX) NULL,
    dtVigenciaIni  DATE          NOT NULL,
    dtVigenciaFim  DATE          NOT NULL,
    vlBaseAdulto   DECIMAL(10,2) NOT NULL DEFAULT 0,
    vlBaseCrianca  DECIMAL(10,2) NOT NULL DEFAULT 0,
    idDestinoIni   INT           NOT NULL,
    idDestinoFim   INT           NOT NULL,
    flAtivo        BIT           NOT NULL DEFAULT 1
);

-- Vendas (cabeçalho)
CREATE TABLE tbVenVendas (
    idVenda        INT           PRIMARY KEY IDENTITY(1,1),
    nrVenda        INT           NOT NULL,
    idCliente      INT           NOT NULL REFERENCES tbGerPessoas(idPessoa),
    idVendedor     INT           NULL     REFERENCES tbGerPessoas(idPessoa),
    dtEmissao      DATETIME      NOT NULL DEFAULT GETDATE(),
    dtViagem       DATE          NULL,
    vlTotal        DECIMAL(12,2) NOT NULL DEFAULT 0,
    vlDesconto     DECIMAL(12,2) NOT NULL DEFAULT 0,
    vlLiquido      DECIMAL(12,2) NOT NULL DEFAULT 0,
    dsStatus       NVARCHAR(20)  NOT NULL DEFAULT 'RASCUNHO'
        CHECK (dsStatus IN ('RASCUNHO','CONFIRMADA','CANCELADA','CONCLUIDA')),
    dsObservacao   NVARCHAR(MAX) NULL,
    dtCriacao      DATETIME      NOT NULL DEFAULT GETDATE(),
    dtAlteracao    DATETIME      NOT NULL DEFAULT GETDATE(),
    idUsuarioCria  INT           NOT NULL,
    idUsuarioAlter INT           NOT NULL
);

-- Itens da venda
CREATE TABLE tbVenVendasItens (
    idItem         INT           PRIMARY KEY IDENTITY(1,1),
    idVenda        INT           NOT NULL REFERENCES tbVenVendas(idVenda),
    idPacote       INT           NULL     REFERENCES tbOpePacotes(idPacote),
    dsDescricao    NVARCHAR(300) NOT NULL,
    tpPessoa       CHAR(3)       NOT NULL CHECK (tpPessoa IN ('ADT','CHD','INF')),
    nrQuantidade   INT           NOT NULL DEFAULT 1,
    vlUnitario     DECIMAL(10,2) NOT NULL,
    vlDesconto     DECIMAL(10,2) NOT NULL DEFAULT 0,
    vlTotal        DECIMAL(10,2) NOT NULL,
    dsStatus       NVARCHAR(20)  NOT NULL DEFAULT 'ATIVO'
);

-- Pagamentos / recebimentos
CREATE TABLE tbFinPagamentos (
    idPagamento    INT           PRIMARY KEY IDENTITY(1,1),
    idVenda        INT           NOT NULL REFERENCES tbVenVendas(idVenda),
    dtPagamento    DATE          NOT NULL,
    dtVencimento   DATE          NOT NULL,
    vlPagamento    DECIMAL(10,2) NOT NULL,
    dsFormaPgto    NVARCHAR(50)  NOT NULL, -- PIX, BOLETO, CARTAO_CREDITO, CARTAO_DEBITO, DINHEIRO
    dsStatus       NVARCHAR(20)  NOT NULL DEFAULT 'PENDENTE'
        CHECK (dsStatus IN ('PENDENTE','PAGO','CANCELADO','ESTORNADO')),
    nrNSU          NVARCHAR(50)  NULL,
    dtCriacao      DATETIME      NOT NULL DEFAULT GETDATE()
);

-- NFS-e emitidas
CREATE TABLE tbFinNFSe (
    idNFSe         INT           PRIMARY KEY IDENTITY(1,1),
    idVenda        INT           NOT NULL REFERENCES tbVenVendas(idVenda),
    nrNota         NVARCHAR(20)  NULL,
    nrSerie        NVARCHAR(10)  NULL,
    dtCompetencia  DATE          NOT NULL,
    vlBruto        DECIMAL(12,2) NOT NULL,
    vlDesconto     DECIMAL(12,2) NOT NULL DEFAULT 0,
    vlLiquido      DECIMAL(12,2) NOT NULL,
    vlISS          DECIMAL(10,2) NOT NULL DEFAULT 0,
    pctISS         DECIMAL(5,2)  NOT NULL DEFAULT 5.00,
    dsStatus       NVARCHAR(20)  NOT NULL DEFAULT 'PENDENTE'
        CHECK (dsStatus IN ('PENDENTE','EMITIDA','CANCELADA','ERRO')),
    dsProtocolo    NVARCHAR(100) NULL,
    dsMensagemErro NVARCHAR(MAX) NULL,
    dtEmissao      DATETIME      NULL,
    dtCriacao      DATETIME      NOT NULL DEFAULT GETDATE(),
    dtAlteracao    DATETIME      NOT NULL DEFAULT GETDATE(),
    idUsuarioCria  INT           NOT NULL,
    idUsuarioAlter INT           NOT NULL
);

-- ============================================================
--  DADOS DE EXEMPLO (use para validar suas queries)
-- ============================================================

INSERT INTO tbGerPessoas (nmPessoa, dsEmail, nrCPFCNPJ, tpPessoa) VALUES
('João Silva',          'joao@email.com',   '111.111.111-11', 'F'),
('Maria Souza',         'maria@email.com',  '222.222.222-22', 'F'),
('Turismo ABC Ltda',    'contato@abc.com',  '00.000.000/0001-00', 'J'),
('Pedro Vendedor',      'pedro@softtur.com','333.333.333-33', 'F'),
('Ana Costa',           'ana@email.com',    '444.444.444-44', 'F');

INSERT INTO tbOpePacotes (nmPacote, dtVigenciaIni, dtVigenciaFim, vlBaseAdulto, vlBaseCrianca, idDestinoIni, idDestinoFim) VALUES
('Foz do Iguaçu 3D/2N',  '2024-01-01', '2024-12-31', 1200.00, 600.00, 1, 2),
('Machu Picchu Express',  '2024-03-01', '2024-11-30', 4500.00, 2250.00, 1, 3),
('Gramado & Canela 4D',   '2024-01-01', '2024-12-31', 890.00, 445.00, 1, 4),
('Fernando de Noronha',   '2024-01-01', '2024-12-31', 3200.00, 1600.00, 1, 5);

INSERT INTO tbVenVendas (nrVenda, idCliente, idVendedor, dtEmissao, dtViagem, vlTotal, vlDesconto, vlLiquido, dsStatus, idUsuarioCria, idUsuarioAlter) VALUES
(1001, 1, 4, DATEADD(DAY, -10, GETDATE()), '2024-08-15', 2400.00, 200.00, 2200.00, 'CONFIRMADA', 1, 1),
(1002, 2, 4, DATEADD(DAY, -5,  GETDATE()), '2024-09-01', 9000.00, 0.00,   9000.00, 'CONFIRMADA', 1, 1),
(1003, 3, 4, DATEADD(DAY, -2,  GETDATE()), '2024-07-20', 1780.00, 100.00, 1680.00, 'CONFIRMADA', 1, 1),
(1004, 1, 4, DATEADD(DAY,-100, GETDATE()), '2024-04-10', 650.00,  0.00,    650.00, 'CONCLUIDA',  1, 1),
(1005, 5, 4, DATEADD(DAY, -1,  GETDATE()), '2024-08-30', 300.00,  0.00,    300.00, 'RASCUNHO',   1, 1);

INSERT INTO tbVenVendasItens (idVenda, idPacote, dsDescricao, tpPessoa, nrQuantidade, vlUnitario, vlDesconto, vlTotal) VALUES
(1, 1, 'Foz do Iguaçu - Adulto',  'ADT', 2, 1200.00, 100.00, 2300.00),
(2, 2, 'Machu Picchu - Adulto',   'ADT', 2, 4500.00, 0.00,   9000.00),
(3, 3, 'Gramado - Adulto',        'ADT', 1,  890.00, 50.00,   840.00),
(3, 3, 'Gramado - Criança',       'CHD', 1,  445.00, 50.00,   395.00),
(3, 3, 'Gramado - Adm Taxa',      'ADT', 1,  500.00, 0.00,    500.00),
(4, 4, 'Fernando de Noronha',     'ADT', 1, 3200.00, 0.00,   3200.00),
(5, 1, 'Foz do Iguaçu - Criança', 'CHD', 1,  300.00, 0.00,    300.00);

INSERT INTO tbFinPagamentos (idVenda, dtPagamento, dtVencimento, vlPagamento, dsFormaPgto, dsStatus) VALUES
(1, DATEADD(DAY,-10,GETDATE()), DATEADD(DAY,-10,GETDATE()), 1100.00, 'CARTAO_CREDITO', 'PAGO'),
(1, DATEADD(DAY,-10,GETDATE()), DATEADD(DAY, 20,GETDATE()), 1100.00, 'BOLETO',         'PENDENTE'),
(2, DATEADD(DAY, -5,GETDATE()), DATEADD(DAY, -5,GETDATE()), 9000.00, 'PIX',            'PAGO'),
(3, DATEADD(DAY, -2,GETDATE()), DATEADD(DAY, 28,GETDATE()), 1680.00, 'CARTAO_CREDITO', 'PENDENTE'),
(4, DATEADD(DAY,-100,GETDATE()),DATEADD(DAY,-100,GETDATE()),650.00,  'DINHEIRO',       'PAGO');

SELECT
    v.nrVenda,
    cli.nmPessoa         AS nmCliente,--faciitar
    pac.nmPacote,
    v.dtEmissao,
    v.vlTotal,
    pg.dsStatus          AS dsStatusPagamento --faciitar
FROM tbVenVendas v
INNER JOIN tbGerPessoas    cli ON cli.idPessoa  = v.idCliente 
LEFT  JOIN tbVenVendasItens vi  ON vi.idVenda   = v.idVenda
LEFT  JOIN tbOpePacotes    pac  ON pac.idPacote  = vi.idPacote
LEFT  JOIN tbFinPagamentos  pg  ON pg.idVenda   = v.idVenda
WHERE v.dtEmissao >= DATEADD(DAY, -90, GETDATE())
  AND v.vlLiquido > 500
ORDER BY v.vlTotal DESC;

--SELECT *
--FROM tbVenVendas
--WHERE YEAR(dtEmissao) = 2024 AND UPPER(nmCliente) LIKE '%A%'

--1o erro: nmCliente nao existe em tbVenVendas -> fzer join

SELECT
    v.dtEmissao,
    cli.nmPessoa AS nmCliente
FROM tbVenVendas v
INNER JOIN tbGerPessoas cli ON cli.idPessoa = v.idCliente
WHERE YEAR(dtEmissao) = 2024 AND UPPER(cli.nmPessoa) LIKE '%TURISMO%'

--SELECT
    --v.dtEmissao,
    --cli.nmPessoa AS nmCliente
--FROM tbVenVendas v
--INNER JOIN tbGerPessoas cli ON cli.idPessoa = v.idCliente
--WHERE YEAR(dtEmissao) = 2027 AND UPPER(cli.nmPessoa) LIKE '%TURISMO%'

--Crie o DDL completo da tabela tbFinNFSe para armazenar notas fiscais de serviço eletrônicas. A tabela deve
--conter:
--• Chave primária auto-incremento
--• FK para tbVenVendas
--• Número e série da nota, data de competência
--• Valores bruto, desconto, líquido e ISS (tipo correto para valores monetários)
--• Percentual de ISS com default 5%
--• Status de emissão com CHECK constraint (PENDENTE, EMITIDA, CANCELADA, ERRO)
--• Protocolo externo e campo de mensagem de erro (opcional)
--• Campos de auditoria: usuário e timestamp de criação e alteração

--já existia apenas copiei e colei entao pode desconsiderar
CREATE TABLE tbFinNFSe (
    idNFSe         INT           PRIMARY KEY IDENTITY(1,1),
    idVenda        INT           NOT NULL REFERENCES tbVenVendas(idVenda),
    
    nrNota         NVARCHAR(20)  NULL,
    nrSerie        NVARCHAR(10)  NULL,
    dtCompetencia  DATE          NOT NULL,
    
    vlBruto        DECIMAL(12,2) NOT NULL,
    vlDesconto     DECIMAL(12,2) NOT NULL DEFAULT 0,
    vlLiquido      DECIMAL(12,2) NOT NULL,
    vlISS          DECIMAL(10,2) NOT NULL DEFAULT 0,
    
    pctISS         DECIMAL(5,2)  NOT NULL DEFAULT 5.00,
    
    dsStatus       NVARCHAR(20)  NOT NULL DEFAULT 'PENDENTE'
        CHECK (dsStatus IN ('PENDENTE','EMITIDA','CANCELADA','ERRO')),
    dsProtocolo    NVARCHAR(100) NULL,
    dsMensagemErro NVARCHAR(MAX) NULL,
    dtEmissao      DATETIME      NULL,

    dtCriacao      DATETIME      NOT NULL DEFAULT GETDATE(),
    dtAlteracao    DATETIME      NOT NULL DEFAULT GETDATE(),
    idUsuarioCria  INT           NOT NULL,
    idUsuarioAlter INT           NOT NULL
);

