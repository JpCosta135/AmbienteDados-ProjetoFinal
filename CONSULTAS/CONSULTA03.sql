USE `sistema_laboratorio`;

SELECT DISTINCT
  p.cpf AS cpf_paciente,
  p.nome AS paciente,
  p.data_nascimento,
  se.data_exame AS data_solicitacao,
  te.nome AS tipo_exame,
  e.data_exame AS data_exame,
  l.prazo AS prazo_laudo,
  CASE
    WHEN l.prazo < CURDATE() THEN 'Atrasado'
    ELSE 'Pendente'
  END AS situacao_laudo
FROM exame e
INNER JOIN laudo l
  ON l.id_laudo = e.id_laudo
INNER JOIN tipo_exame te
  ON te.id_tipo_exame = e.id_tipo_exame
INNER JOIN solicitacao_exame_item sei
  ON sei.id_exame = e.id_exame
INNER JOIN solicitacao_exame se
  ON se.id_solicitacao_exame = sei.id_solicitacao_exame
INNER JOIN paciente p
  ON p.cpf = se.cpf_paciente
WHERE l.resultado IS NULL
   OR TRIM(l.resultado) = ''
ORDER BY l.prazo ASC, p.nome ASC, te.nome ASC;