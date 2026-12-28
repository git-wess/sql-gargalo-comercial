-- Ranking comercial: receita, ticket médio e meta por vendedor
-- Objetivo: enxergar gargalos da operação comercial numa consulta só.
--   * Receita alta x faturado baixo  -> gargalo entre venda e faturamento
--   * Muitos pedidos, ticket baixo   -> esforço pulverizado
--   * Meta concentrada em poucos     -> risco de dependência
--   * Clientes ativos caindo         -> carteira encolhendo
SELECT
    v.regiao,
    v.nome_vendedor,
    COUNT(DISTINCT p.id_pedido)              AS qtd_pedidos,
    COUNT(DISTINCT p.id_cliente)             AS clientes_ativos,
    SUM(p.valor_total)                       AS receita_total,
    ROUND(AVG(p.valor_total), 2)             AS ticket_medio,
    SUM(CASE WHEN p.status = 'faturado'
             THEN p.valor_total ELSE 0 END)  AS receita_faturada,
    ROUND(SUM(p.valor_total) * 100.0
          / NULLIF(v.meta_mensal, 0), 1)     AS pct_meta,
    RANK() OVER (
        PARTITION BY v.regiao
        ORDER BY SUM(p.valor_total) DESC
    )                                        AS ranking_regiao
FROM pedidos p
INNER JOIN vendedores v
        ON v.id_vendedor = p.id_vendedor
WHERE p.data_pedido >= DATE '2026-12-01'
  AND p.data_pedido <  DATE '2027-01-01'
  AND p.status <> 'cancelado'
GROUP BY v.regiao, v.nome_vendedor, v.meta_mensal
HAVING SUM(p.valor_total) > 0
ORDER BY v.regiao, receita_total DESC;
