# Projeto – Análise de Vendas (SQL)

## 📌 Contexto
Projeto de análise de dados de vendas utilizando PostgreSQL, com foco em criação de consultas analíticas e apoio à tomada de decisão.

## 🗄️ Estrutura do Banco
Tabelas:
- cliente
- produto
- venda

Relacionamentos:
- venda.cliente_id → cliente.id
- venda.produto_id → produto.id

## 🧠 Camada Analítica (SQL)
Foram desenvolvidas views analíticas para:
- Faturamento mensal
- Ticket médio
- Ranking de clientes
- Ranking de produtos
- Faturamento por categoria
- Análise de Pareto (80/20)

## ⚡ Performance
Foram criados índices para:
- Chaves estrangeiras
- Coluna de data
- Consultas por cliente e período

## 📊 Visualização
Os dados foram consumidos no Power BI a partir das views do PostgreSQL para construção de dashboard analítico.

## 🛠️ Tecnologias
- PostgreSQL
- SQL
- Power BI
- GitHub

## ▶️ Como executar
1. Executar `create_tables.sql`
2. Executar `insert_fake_data.sql`
3. Executar `indexes.sql`
4. Executar `views.sql`
