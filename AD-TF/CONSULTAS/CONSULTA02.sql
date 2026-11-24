USE `sistema_laboratorio`;

SELECT
  se.id_solicitacao_exame,
  se.data_exame AS data_solicitacao,
  COALESCE(c.nome, 'Particular') AS convenio,
  COUNT(sei.id_exame) AS qtd_exames,
  COALESCE(SUM(e.preco), 0.00) AS valor_total_solicitacao
FROM solicitacao_exame se
LEFT JOIN convenio c
  ON c.id_convenio = se.id_convenio
LEFT JOIN solicitacao_exame_item sei
  ON sei.id_solicitacao_exame = se.id_solicitacao_exame
LEFT JOIN exame e
  ON e.id_exame = sei.id_exame
GROUP BY
  se.id_solicitacao_exame,
  se.data_exame,
  c.id_convenio,
  c.nome
ORDER BY
  se.id_solicitacao_exame ASC,
  se.data_exame DESC,
  convenio ASC;
