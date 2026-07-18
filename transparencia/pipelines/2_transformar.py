# Importando banco

import banco

# 1) Esvaziar as tabelas SILVER (idempotencia)
LIMPAR_SILVER = [
    "DELETE FROM silver_pagamento",
    "DELETE FROM silver_passagem",
    "DELETE FROM silver_trecho",
    "DELETE FROM silver_viagem",
]

# 2) Queries de Carga de Dados (RAW -> SILVER)
SQL_VIAGEM = """
INSERT INTO silver_viagem (
    id_viagem, num_proposta, situacao, viagem_urgente,
    cod_orgao_superior, nome_orgao_superior, nome_viajante, cargo,
    data_inicio, data_fim, destinos, motivo,
    valor_diarias, valor_passagens, valor_devolucao, valor_outros_gastos
)
SELECT
    identificador_processo_viagem, 
    numero_proposta_pcdp, 
    situacao, 
    viagem_urgente,
    codigo_orgao_superior, 
    nome_orgao_superior, 
    NULL, 
    NULL,
    STR_TO_DATE(NULLIF(TRIM(periodo_data_inicio), ''), '%d/%m/%Y'),
    STR_TO_DATE(NULLIF(TRIM(periodo_data_fim),    ''), '%d/%m/%Y'),
    destinos, 
    motivo,
    CAST(REPLACE(REPLACE(NULLIF(TRIM(valor_diarias),       ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(REPLACE(NULLIF(TRIM(valor_passagens),     ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    0.00, 
    0.00
FROM raw_viagem
"""

# Transforma os trechos de cada viagem.
SQL_TRECHO = """
INSERT INTO silver_trecho (
    id_viagem, sequencia_trecho, origem_data, origem_uf, origem_cidade,
    destino_data, destino_uf, destino_cidade, meio_transporte, numero_diarias
)
SELECT
    identificador_processo_viagem, 
    CAST(NULLIF(TRIM(sequencia_trecho), '') AS UNSIGNED),
    STR_TO_DATE(NULLIF(TRIM(origem_data), ''), '%d/%m/%Y'),
    origem_uf, 
    origem_cidade,
    STR_TO_DATE(NULLIF(TRIM(destino_data), ''), '%d/%m/%Y'),
    destino_uf, 
    destino_cidade,
    meio_transporte,
    CAST(REPLACE(REPLACE(NULLIF(TRIM(numero_diarias), ''), '.', ''), ',', '.') AS DECIMAL(10,2))
FROM raw_trecho
WHERE identificador_processo_viagem IN (SELECT id_viagem FROM silver_viagem)
"""

"""

# Transforma os dados de passagens aéreas/terrestres compradas.
SQL_PASSAGEM = """
SQL_PASSAGEM = """
INSERT INTO silver_passagem (
    id_viagem, meio_transporte,
    pais_origem_ida, uf_origem_ida, cidade_origem_ida,
    pais_destino_ida, uf_destino_ida, cidade_destino_ida,
    pais_origem_volta, uf_origem_volta, cidade_origem_volta,
    pais_destino_volta, uf_destino_volta, cidade_destino_volta,
    valor_passagem, taxa_servico, data_emissao
)
SELECT
    identificador_processo_viagem, 
    meio_transporte,
    pais_origem_ida, uf_origem_ida, cidade_origem_ida,
    pais_destino_ida, uf_destino_ida, cidade_destino_ida,
    pais_origem_volta, uf_origem_volta, cidade_origem_volta,
    pais_destino_volta, uf_destino_volta, cidade_destino_volta,
    CAST(REPLACE(REPLACE(NULLIF(TRIM(valor_passagem), ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(REPLACE(NULLIF(TRIM(taxa_servico),   ''), '.', ''), ',', '.') AS DECIMAL(10,2)),
    STR_TO_DATE(NULLIF(TRIM(data_emissao_compra), ''), '%d/%m/%Y')
FROM raw_passagem
WHERE identificador_processo_viagem IN (SELECT id_viagem FROM silver_viagem)
"""




# Processa e padroniza as informações de pagamentos efetuados.
SQL_PAGAMENTO = """
INSERT INTO silver_pagamento (
    id_viagem, num_proposta, nome_orgao_pagador, nome_ug_pagadora, tipo_pagamento, valor
)
SELECT
    identificador_processo_viagem, 
    numero_proposta_pcdp, 
    nome_do_orgao_pagador, 
    nome_da_unidade_gestora_pagadora, 
    tipo_de_pagamento,
    CAST(REPLACE(REPLACE(NULLIF(TRIM(valor), ''), '.', ''), ',', '.') AS DECIMAL(10,2))
FROM raw_pagamento
WHERE identificador_processo_viagem IN (SELECT id_viagem FROM silver_viagem)
"""




# Regras de negocio para calcular o valor total da viagem e a duracao em dias.
SQL_CALC_VIAGEM = """
UPDATE silver_viagem
SET valor_total = COALESCE(valor_diarias, 0) + COALESCE(valor_passagens, 0) + COALESCE(valor_outros_gastos, 0) - COALESCE(valor_devolucao, 0),
    duracao_dias = DATEDIFF(data_fim, data_inicio)
"""

# Aplicando a função principal (main) para executar a transformação e carga de dados na camada SILVER. 
def main():
    print("=== TRANSFORMACAO + CAMADA SILVER ===")
    try:
        conexao = banco.conectar()

        print("[1/3] Limpando a camada SILVER...")
        for comando in LIMPAR_SILVER:
            banco.executar(conexao, comando)

        print("[2/3] Copiando e convertendo RAW -> SILVER...")
        banco.executar(conexao, SQL_VIAGEM)
        print("      silver_viagem OK")
        banco.executar(conexao, SQL_TRECHO)
        print("      silver_trecho OK")
        banco.executar(conexao, SQL_PASSAGEM)
        print("      silver_passagem OK")
        banco.executar(conexao, SQL_PAGAMENTO)
        print("      silver_pagamento OK")

        print("[3/3] Calculando valor_total e duracao_dias...")
        banco.executar(conexao, SQL_CALC_VIAGEM)
        print("      Calculos concluidos OK")

        conexao.close()
        print("=== Camada SILVER concluida com sucesso! ===")
    except Exception as erro:
        print("[ERRO] Algo deu errado:", erro)
        raise

if __name__ == "__main__":
    main()

