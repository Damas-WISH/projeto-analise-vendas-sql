-------------------------------------------------------------

CREATE OR REPLACE VIEW dim_cliente AS
SELECT
  id AS cliente_id,
  nome,
  cidade
FROM cliente;

-------------------------------------------------------------

CREATE OR REPLACE VIEW dim_produto AS
SELECT
  id AS produto_id,
  nome,
  categoria,
  preco
FROM produto;

-------------------------------------------------------------

CREATE OR REPLACE VIEW fato_venda AS
SELECT
  id AS venda_id,
  cliente_id,
  produto_id,
  data_venda,
  quantidade,
  valor_total
FROM venda;

-------------------------------------------------------------

CREATE OR REPLACE VIEW kpi_vendas_mensal AS
SELECT
  DATE_TRUNC('month', data_venda)::date AS mes,
  COUNT(*) AS total_vendas,
  SUM(valor_total) AS faturamento,
  AVG(valor_total) AS ticket_medio,
  SUM(quantidade) AS itens_vendidos
FROM venda
GROUP BY 1
ORDER BY 1;

-------------------------------------------------------------

CREATE OR REPLACE VIEW ranking_clientes_por_faturamento AS
SELECT
  v.cliente_id,
  c.nome,
  c.cidade,
  SUM(v.valor_total) AS faturamento_total,
  COUNT(*) AS total_vendas
FROM venda v
JOIN cliente c ON c.id = v.cliente_id
GROUP BY v.cliente_id, c.nome, c.cidade
ORDER BY faturamento_total DESC;

-------------------------------------------------------------

CREATE OR REPLACE VIEW ranking_produtos_por_faturamento AS
SELECT
  v.produto_id,
  p.nome,
  p.categoria,
  SUM(v.valor_total) AS faturamento_total,
  SUM(v.quantidade) AS itens_vendidos
FROM venda v
JOIN produto p ON p.id = v.produto_id
GROUP BY v.produto_id, p.nome, p.categoria
ORDER BY faturamento_total DESC;

-------------------------------------------------------------
CREATE OR REPLACE VIEW faturamento_por_categoria AS
SELECT
  p.categoria,
  SUM(v.valor_total) AS faturamento_total,
  SUM(v.quantidade) AS itens_vendidos
FROM venda v
JOIN produto p ON p.id = v.produto_id
GROUP BY p.categoria
ORDER BY faturamento_total DESC;

-------------------------------------------------------------

CREATE OR REPLACE VIEW pareto_faturamento_clientes AS
WITH base AS (
  SELECT
    v.cliente_id,
    c.nome,
    SUM(v.valor_total) AS faturamento_total
  FROM venda v
  JOIN cliente c ON c.id = v.cliente_id
  GROUP BY v.cliente_id, c.nome
),
ordenado AS (
  SELECT
    cliente_id,
    nome,
    faturamento_total,
    SUM(faturamento_total) OVER (ORDER BY faturamento_total DESC) AS acumulado,
    SUM(faturamento_total) OVER () AS total_geral
  FROM base
)
SELECT
  cliente_id,
  nome,
  faturamento_total,
  acumulado,
  total_geral,
  ROUND((acumulado / NULLIF(total_geral, 0)) * 100, 2) AS percentual_acumulado
FROM ordenado
ORDER BY faturamento_total DESC;

-------------------------------------------------------------
