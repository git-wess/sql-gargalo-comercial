# SQL — Gargalo comercial

Treino de SQL com problema real do cotidiano comercial: numa consulta só,
enxergar quem está performando, quem está travado e onde a operação perde
dinheiro sem perceber.

## A query

[`ranking-comercial-gargalo.sql`](ranking-comercial-gargalo.sql) junta
`pedidos` e `vendedores` e entrega, por região e vendedor:

- quantidade de pedidos e clientes ativos
- receita total e ticket médio
- receita faturada
- % da meta mensal
- ranking do vendedor dentro da região

Conceitos usados: `JOIN`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`,
`CASE WHEN`, agregações (`SUM`, `AVG`, `COUNT DISTINCT`) e função de
janela (`RANK() OVER PARTITION BY`).

## Como ler o gargalo

- **Receita alta, faturado baixo** — o gargalo não é venda, é o caminho
  até faturar (aprovação, crédito, expedição).
- **Muitos pedidos, ticket médio baixo** — esforço pulverizado em cliente
  de baixo retorno.
- **Meta concentrada em 1 ou 2 vendedores** — risco de dependência e
  meta mal distribuída.
- **Clientes ativos caindo com receita estável** — a carteira está
  encolhendo em silêncio.

## Impacto no departamento

Transforma dado de pedido em decisão: quem precisa de ação, onde a receita
vaza entre venda e faturamento e qual região exige atenção antes do
fechamento do mês — não depois.

---

Wesley Sales — Analista de Dados e BI
Portfólio: https://git-wess.github.io/resume/ ·
LinkedIn: https://www.linkedin.com/in/datawes
