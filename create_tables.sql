CREATE TABLE cliente (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  cidade VARCHAR(50)
);

CREATE TABLE produto (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  categoria VARCHAR(50),
  preco NUMERIC(10,2)
);

CREATE TABLE venda (
  id SERIAL PRIMARY KEY,
  cliente_id INT REFERENCES cliente(id),
  produto_id INT REFERENCES produto(id),
  data_venda DATE,
  quantidade INT,
  valor_total NUMERIC(10,2)
);
