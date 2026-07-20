USE transparencia;

DROP TABLE IF EXISTS gold_por_orgao;

CREATE TABLE gold_por_orgao AS
SELECT
    nome_orgao_superior AS orgao,
    COUNT(*) AS total_viagens,
    ROUND(SUM(valor_total), 2) AS custo_total,
    ROUND(AVG(valor_total), 2) AS custo_medio
FROM silver_viagem
WHERE nome_orgao_superior IS NOT NULL
  AND nome_orgao_superior <> ''
GROUP BY nome_orgao_superior
ORDER BY custo_total DESC;


SELECT *
FROM gold_por_orgao
ORDER BY custo_total DESC
LIMIT 10;


CREATE TABLE gold_por_destino AS
SELECT
    t.destino_uf AS uf,
    t.destino_cidade AS cidade_destino,
    COUNT(DISTINCT t.id_viagem) AS total_viagens,
    ROUND(SUM(v.valor_total), 2) AS custo_total,
    ROUND(AVG(v.valor_total), 2) AS custo_medio_viagem
FROM (
    SELECT DISTINCT
        id_viagem,
        destino_uf,
        destino_cidade
    FROM silver_trecho
    WHERE destino_cidade IS NOT NULL
      AND destino_cidade <> ''
      AND destino_uf IS NOT NULL
      AND destino_uf <> ''
) AS t
INNER JOIN silver_viagem AS v
    ON t.id_viagem = v.id_viagem
WHERE v.valor_total IS NOT NULL
GROUP BY
    t.destino_uf,
    t.destino_cidade
ORDER BY custo_total DESC;


DROP VIEW IF EXISTS vw_gold_por_orgao;

CREATE VIEW vw_gold_por_orgao AS
SELECT
    nome_orgao_superior AS orgao,
    COUNT(*) AS total_viagens,
    ROUND(SUM(valor_total),2) AS custo_total,
    ROUND(AVG(valor_total),2) AS custo_medio
FROM silver_viagem
WHERE nome_orgao_superior IS NOT NULL
  AND nome_orgao_superior <> ''
GROUP BY nome_orgao_superior;


SELECT *
FROM vw_gold_por_orgao
ORDER BY custo_total DESC;



DROP VIEW IF EXISTS vw_gold_por_destino;

CREATE VIEW vw_gold_por_destino AS
SELECT
    t.destino_uf AS uf,
    t.destino_cidade AS cidade_destino,
    COUNT(DISTINCT t.id_viagem) AS total_viagens,
    ROUND(SUM(v.valor_total),2) AS custo_total,
    ROUND(AVG(v.valor_total),2) AS custo_medio_viagem
FROM (
    SELECT DISTINCT
        id_viagem,
        destino_uf,
        destino_cidade
    FROM silver_trecho
    WHERE destino_cidade IS NOT NULL
      AND destino_cidade <> ''
      AND destino_uf IS NOT NULL
      AND destino_uf <> ''
) t
INNER JOIN silver_viagem v
    ON t.id_viagem = v.id_viagem
GROUP BY
    t.destino_uf,
    t.destino_cidade;
    
USE transparencia;

SELECT *
FROM gold_por_destino
LIMIT 10;



DROP TABLE IF EXISTS gold_por_uf;

CREATE TABLE gold_por_uf AS
SELECT
    destino_uf AS uf,
    COUNT(*) AS total_trechos
FROM silver_trecho
WHERE destino_uf IS NOT NULL
  AND destino_uf <> ''
GROUP BY destino_uf
ORDER BY total_trechos DESC;



DROP VIEW IF EXISTS vw_gold_por_uf;

CREATE VIEW vw_gold_por_uf AS
SELECT
    destino_uf AS uf,
    COUNT(*) AS total_trechos
FROM silver_trecho
WHERE destino_uf IS NOT NULL
  AND destino_uf <> ''
GROUP BY destino_uf;