USE `sistema_laboratorio`;

SELECT
  YEAR(se.data_exame) AS ano,
  MONTH(se.data_exame) AS mes,
  DATE_FORMAT(se.data_exame, '%Y-%m') AS competencia,
  c.nome AS convenio,
  c.limite_mensal,
  COALESCE(SUM(CASE
    WHEN l.resultado IS NOT NULL AND TRIM(l.resultado) <> '' THEN e.preco
    ELSE 0.00
  END), 0.00) AS valor_recebido,
  COALESCE(SUM(CASE
    WHEN l.resultado IS NULL OR TRIM(l.resultado) = '' THEN e.preco
    ELSE 0.00
  END), 0.00) AS valor_a_receber,
  COALESCE(SUM(e.preco), 0.00) AS valor_total_competencia
FROM solicitacao_exame se
INNER JOIN convenio c
  ON c.id_convenio = se.id_convenio
INNER JOIN solicitacao_exame_item sei
  ON sei.id_solicitacao_exame = se.id_solicitacao_exame
INNER JOIN exame e
  ON e.id_exame = sei.id_exame
INNER JOIN laudo l
  ON l.id_laudo = e.id_laudo
WHERE se.id_convenio IS NOT NULL
GROUP BY
  YEAR(se.data_exame),
  MONTH(se.data_exame),
  DATE_FORMAT(se.data_exame, '%Y-%m'),
  c.id_convenio,
  c.nome,
  c.limite_mensal
ORDER BY ano DESC, mes DESC, c.nome ASC;