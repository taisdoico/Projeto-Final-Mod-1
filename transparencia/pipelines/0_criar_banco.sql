
-- Arquivo: 0_criar_banco.sql
-- Criando o banco de dados do projeto "transparencia"

DROP DATABASE IF EXISTS transparencia;

CREATE DATABASE transparencia
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE transparencia;

CREATE TABLE raw_viagem (
    identificador_processo_viagem    VARCHAR(20),
    numero_proposta_pcdp             VARCHAR(20),
    situacao                         VARCHAR(50),
    viagem_urgente                   VARCHAR(5),
    justificativa_urgencia_viagem    VARCHAR(4000),
    codigo_orgao_superior            VARCHAR(20),
    nome_orgao_superior              VARCHAR(255),
    codigo_orgao_solicitante         VARCHAR(20),
    nome_orgao_solicitante           VARCHAR(255),
    cpf_viajante                     VARCHAR(20),
    nome                             VARCHAR(255),
    cargo                            VARCHAR(255),
    funcao                           VARCHAR(255),
    descricao_funcao                 VARCHAR(255),
    periodo_data_inicio              VARCHAR(20),
    periodo_data_fim                 VARCHAR(20),
    destinos                         VARCHAR(4000),
    motivo                           VARCHAR(4000),
    valor_diarias                    VARCHAR(20),
    valor_passagens                  VARCHAR(20),
    valor_devolucao                  VARCHAR(20),
    valor_outros_gastos              VARCHAR(20)
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;

-- Tabela: raw_trecho
CREATE TABLE raw_trecho (
    identificador_processo_viagem    VARCHAR(20),
    numero_proposta_pcdp             VARCHAR(20),
    sequencia_trecho                 VARCHAR(20),
    origem_data                      VARCHAR(20),
    origem_pais                      VARCHAR(255),
    origem_uf                        VARCHAR(40),
    origem_cidade                    VARCHAR(255),
    destino_data                     VARCHAR(20),
    destino_pais                     VARCHAR(255),
    destino_uf                       VARCHAR(40),
    destino_cidade                   VARCHAR(255),
    meio_transporte                  VARCHAR(100),
    numero_diarias                   VARCHAR(20),
    missao                           VARCHAR(255)
) ENGINE=InnoDB;

-- Tabela: raw_passagem
CREATE TABLE raw_passagem (
    identificador_processo_viagem    VARCHAR(20),
    numero_proposta_pcdp             VARCHAR(20),
    meio_transporte                  VARCHAR(100),
    pais_origem_ida                  VARCHAR(100),
    uf_origem_ida                    VARCHAR(40),
    cidade_origem_ida                VARCHAR(255),
    pais_destino_ida                 VARCHAR(100),
    uf_destino_ida                   VARCHAR(40),
    cidade_destino_ida               VARCHAR(255),
    pais_origem_volta                VARCHAR(100),
    uf_origem_volta                  VARCHAR(40),
    cidade_origem_volta              VARCHAR(255),
    pais_destino_volta               VARCHAR(100),
    uf_destino_volta                 VARCHAR(40),
    cidade_destino_volta             VARCHAR(255),
    valor_passagem                   VARCHAR(20),
    taxa_servico                     VARCHAR(20),
    data_emissao_compra              VARCHAR(20),
    hora_emissao_compra              VARCHAR(20)
) ENGINE=InnoDB;

-- Tabela: raw_pagamento
CREATE TABLE raw_pagamento (
    identificador_processo_viagem    VARCHAR(20),
    numero_proposta_pcdp             VARCHAR(20),
    codigo_do_orgao_superior         VARCHAR(20),
    nome_do_orgao_superior           VARCHAR(255),
    codigo_do_orgao_pagador          VARCHAR(20),
    nome_do_orgao_pagador            VARCHAR(255),
    codigo_da_unidade_gestora_pag    VARCHAR(20),
    nome_da_unidade_gestora_pagadora VARCHAR(255),
    tipo_de_pagamento                VARCHAR(100),
    valor                            VARCHAR(20)
) ENGINE=InnoDB;

-- Tabela: silver_viagem
CREATE TABLE silver_viagem (
    id_viagem                        VARCHAR(20),
    num_proposta                     VARCHAR(20),
    situacao                         VARCHAR(50),
    viagem_urgente                   VARCHAR(5),
    cod_orgao_superior               VARCHAR(20),
    nome_orgao_superior              VARCHAR(255) NOT NULL, -- Constraint 1: NOT NULL
    nome_viajante                    VARCHAR(255),
    cargo                            VARCHAR(255),
    data_inicio                      DATE,
    data_fim                         DATE,
    destinos                         VARCHAR(4000),
    motivo                           VARCHAR(4000),
    valor_diarias                    DECIMAL(10,2),
    valor_passagens                  DECIMAL(10,2),
    valor_devolucao                  DECIMAL(10,2),
    valor_outros_gastos              DECIMAL(10,2),
    valor_total                      DECIMAL(12,2),
    duracao_dias                     INT,
    
    CONSTRAINT pk_silver_viagem PRIMARY KEY (id_viagem),
    CONSTRAINT chk_valor_diarias_positivo CHECK (valor_diarias >= 0) -- Constraint 2: CHECK
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;

-- Tabela: silver_passagem
CREATE TABLE silver_passagem (
    id_passagem                      INT AUTO_INCREMENT,
    id_viagem                        VARCHAR(20) NOT NULL,
    meio_transporte                  VARCHAR(50),
    pais_origem_ida                  VARCHAR(50),
    uf_origem_ida                    VARCHAR(40),
    cidade_origem_ida                VARCHAR(80),
    pais_destino_ida                 VARCHAR(50),
    uf_destino_ida                   VARCHAR(40),
    cidade_destino_ida               VARCHAR(80),
    pais_origem_volta                VARCHAR(50),
    uf_origem_volta                  VARCHAR(40),
    cidade_origem_volta              VARCHAR(80),
    pais_destino_volta               VARCHAR(50),
    uf_destino_volta                 VARCHAR(40),
    cidade_destino_volta             VARCHAR(80),
    valor_passagem                   DECIMAL(10,2),
    taxa_servico                     DECIMAL(10,2),
    data_emissao                     DATE,
    
    CONSTRAINT pk_silver_passagem PRIMARY KEY (id_passagem),
    CONSTRAINT fk_passagem_viagem FOREIGN KEY (id_viagem) REFERENCES silver_viagem(id_viagem),
    CONSTRAINT chk_valor_passagem_positivo CHECK (valor_passagem >= 0), -- Constraint 1: CHECK
    CONSTRAINT chk_taxa_servico_positivo CHECK (taxa_servico >= 0)      -- Constraint 2: CHECK
) ENGINE=InnoDB;

-- Tabela: silver_pagamento
CREATE TABLE silver_pagamento (
    id_pagamento                     INT AUTO_INCREMENT,
    id_viagem                        VARCHAR(20) NOT NULL,
    num_proposta                     VARCHAR(20),
    nome_orgao_pagador               VARCHAR(255),
    nome_ug_pagadora                 VARCHAR(255),
    tipo_pagamento                   VARCHAR(50) NOT NULL, -- Constraint 2: NOT NULL
    valor                            DECIMAL(10,2),
    
    CONSTRAINT pk_silver_pagamento PRIMARY KEY (id_pagamento),
    CONSTRAINT fk_pagamento_viagem FOREIGN KEY (id_viagem) REFERENCES silver_viagem(id_viagem),
    CONSTRAINT chk_valor_pagamento_positivo CHECK (valor >= 0) -- Constraint 1: CHECK
) ENGINE=InnoDB;

-- Tabela: silver_trecho
CREATE TABLE silver_trecho (
    id_trecho                        INT AUTO_INCREMENT,
    id_viagem                        VARCHAR(20) NOT NULL,
    sequencia_trecho                 INT,
    origem_data                      DATE,
    origem_uf                        VARCHAR(40),
    origem_cidade                    VARCHAR(80),
    destino_data                     DATE,
    destino_uf                       VARCHAR(40),
    destino_cidade                   VARCHAR(80),
    meio_transporte                  VARCHAR(50),
    numero_diarias                   DECIMAL(10,2),
    
    CONSTRAINT pk_silver_trecho PRIMARY KEY (id_trecho),
    CONSTRAINT fk_trecho_viagem FOREIGN KEY (id_viagem) REFERENCES silver_viagem(id_viagem),
    CONSTRAINT chk_numero_diarias_positivo CHECK (numero_diarias >= 0), -- Constraint 1: CHECK
    CONSTRAINT uq_id_viagem_sequencia UNIQUE (id_viagem, sequencia_trecho) -- Constraint 2: UNIQUE
) ENGINE=InnoDB;





