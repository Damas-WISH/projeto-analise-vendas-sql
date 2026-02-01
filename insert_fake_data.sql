
INSERT INTO cliente (nome, cidade)
SELECT
  'Cliente ' || gs AS nome,
  (ARRAY[
    'São Paulo','Rio de Janeiro','Curitiba','Florianópolis','Porto Alegre',
    'Belo Horizonte','Brasília','Salvador','Recife','Fortaleza',
    'Campinas','Goiânia','Vitória','Manaus','Belém'
  ])[ (1 + floor(random() * 15))::int ] AS cidade
FROM generate_series(1, 500) gs;


WITH categorias AS (
  SELECT unnest(ARRAY['Eletrônicos','Acessórios','Casa','Esporte','Beleza','Moda']) AS categoria
)
INSERT INTO produto (nome, categoria, preco)
SELECT
  'Produto ' || gs AS nome,
  (SELECT categoria FROM categorias ORDER BY random() LIMIT 1) AS categoria,
  ROUND((20 + random() * 980)::numeric, 2) AS preco   -- 20 a 1000
FROM generate_series(1, 60) gs;


WITH top_clientes AS (
  SELECT id
  FROM cliente
  ORDER BY id
  LIMIT (SELECT (COUNT(*) * 0.2)::int FROM cliente)
),
linhas AS (
  SELECT
    tc.id AS cliente_id,
    pr.id AS produto_id,
    pr.preco AS preco,
    (1 + floor(random() * 6))::int AS quantidade, 
    (0.95::numeric + (random()::numeric * 0.10::numeric)) AS fator, 
    CASE
      WHEN random() < 0.30 THEN
       
        (date_trunc('year', CURRENT_DATE)::date + interval '10 months' + (random() * 61) * interval '1 day')::date
      ELSE
        (CURRENT_DATE - (random() * 365)::int)
    END AS data_venda
  FROM top_clientes tc
  CROSS JOIN generate_series(1, 80) gs            
  CROSS JOIN LATERAL (
    SELECT id, preco
    FROM produto
    ORDER BY random()
    LIMIT 1
  ) pr
)
INSERT INTO venda (cliente_id, produto_id, data_venda, quantidade, valor_total)
SELECT
  cliente_id,
  produto_id,
  data_venda,
  quantidade,
  ROUND((preco * quantidade * fator)::numeric, 2) AS valor_total
FROM linhas;


WITH normal_clientes AS (
  SELECT id
  FROM cliente
  WHERE id > (SELECT (COUNT(*) * 0.2)::int FROM cliente)
),
linhas AS (
  SELECT
    nc.id AS cliente_id,
    pr.id AS produto_id,
    pr.preco AS preco,
    (1 + floor(random() * 3))::int AS quantidade, 
    (0.95::numeric + (random()::numeric * 0.10::numeric)) AS fator, 
    CASE
      WHEN random() < 0.20 THEN
        (date_trunc('year', CURRENT_DATE)::date + interval '10 months' + (random() * 61) * interval '1 day')::date
      ELSE
        (CURRENT_DATE - (random() * 365)::int)
    END AS data_venda
  FROM normal_clientes nc
  CROSS JOIN generate_series(1, 10) gs            
  CROSS JOIN LATERAL (
    SELECT id, preco
    FROM produto
    ORDER BY random()
    LIMIT 1
  ) pr
)
INSERT INTO venda (cliente_id, produto_id, data_venda, quantidade, valor_total)
SELECT
  cliente_id,
  produto_id,
  data_venda,
  quantidade,
  ROUND((preco * quantidade * fator)::numeric, 2) AS valor_total
FROM linhas;

