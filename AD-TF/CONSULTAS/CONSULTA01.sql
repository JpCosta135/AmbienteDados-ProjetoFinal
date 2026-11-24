USE `sistema_laboratorio`;

SELECT
  e.id_exame AS id_exame,
  e.data_exame,
  te.nome AS tipo_exame,
  e.preco AS valor_exame,
  m.nome AS medico_solicitante
FROM exame e
INNER JOIN tipo_exame te
  ON te.id_tipo_exame = e.id_tipo_exame
LEFT JOIN solicitacao_exame_item sei
  ON sei.id_exame = e.id_exame
LEFT JOIN solicitacao_exame se
  ON se.id_solicitacao_exame = sei.id_solicitacao_exame
LEFT JOIN medico m
  ON m.crm = se.crm
WHERE e.data_exame BETWEEN '2026-11-01' AND '2026-11-30'
ORDER BY e.data_exame DESC, te.nome ASC, m.nome ASC;