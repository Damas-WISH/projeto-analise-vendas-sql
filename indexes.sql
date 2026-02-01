CREATE INDEX idx_venda_cliente ON venda(cliente_id);
CREATE INDEX idx_venda_produto ON venda(produto_id);
CREATE INDEX idx_venda_data ON venda(data_venda);
CREATE INDEX idx_venda_cliente_data ON venda(cliente_id, data_venda);
