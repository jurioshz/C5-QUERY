Ticket: 805029
Solicitado por: Mariane

select X.NROEMPRESA EMPRESA, Z.SEQREDE, Z.DESCRICAO REDE, X.SEQPESSOA, P.NOMERAZAO PESSOA,
X.NROTITULO TITULO, X.SERIETITULO SERIE, X.NROPARCELA PARCELA, X.CODESPECIE ESPECIE, X.SEQTITULO,
to_char(X.DTAEMISSAO, 'dd/mm/yyyy') EMISSAO, to_char(X.DTAVENCIMENTO, 'dd/mm/yyyy') VENCIMENTO, X.VLRORIGINAL VLR_ORIGINAL,
round(X.VLRORIGINAL - NVL(X.VLRPAGO, 0), 2) VLR_ABERTO,
decode(X.ABERTOQUITADO, 'A', 'Aberto', 'Q', 'Quitado', X.ABERTOQUITADO) ABERTO_QUITADO,
(select max(XVII.CODCARTEIRA) from consinco.FI_TITULOBCO XVII where XVII.SEQTITULO = X.SEQTITULO) CARTEIRA,
(select max(XVII.NOSSONUMERO) from consinco.FI_TITULOBCO XVII where XVII.SEQTITULO = X.SEQTITULO) NOSSO_NUMERO,
(select max(nvl(XVII.TITREJEITADO, 'N')) from consinco.FI_TITULOBCO XVII where XVII.SEQTITULO = X.SEQTITULO) REJEITADO,
to_char((select max(XI.DTAHORA) from consinco.FI_MOVOCOR XI where XI.SEQIDENTIFICA = X.SEQTITULO and XI.CODOCORRENCIA = 1), 'dd/mm/yyyy hh24:mi:ss') DTA_REMESSA_BANCO,
(select max(XI.USUALTERACAO) from consinco.FI_MOVOCOR XI where XI.SEQIDENTIFICA = X.SEQTITULO and XI.CODOCORRENCIA = 1 and XI.DTAHORA = (select max(XII.DTAHORA) from consinco.FI_MOVOCOR XII where XII.SEQIDENTIFICA = X.SEQTITULO and XII.CODOCORRENCIA = 1)) USU_REMESSA,
to_char((select max(XIII.DTAHORA) from consinco.FI_MOVOCOR XIII where XIII.SEQIDENTIFICA = X.SEQTITULO and XIII.CODOCORRENCIA = 31), 'dd/mm/yyyy hh24:mi:ss') DTA_ENTRADA_CONFIRMADA,
case when (select count(1) from consinco.FI_MOVOCOR XIV where XIV.SEQIDENTIFICA = X.SEQTITULO and XIV.CODOCORRENCIA = 31) > 0 then 'Registrado - confirmado' when (select count(1) from consinco.FI_MOVOCOR XV where XV.SEQIDENTIFICA = X.SEQTITULO and XV.CODOCORRENCIA = 1) > 0 then 'Remessa enviada - aguardando confirmacao' else 'Nao registrado' end STATUS_BANCO
from consinco.FI_TITULO X, consinco.GE_PESSOA P, consinco.GE_REDEPESSOA Y, consinco.GE_REDE Z
where X.SEQPESSOA = P.SEQPESSOA
and Y.SEQPESSOA = X.SEQPESSOA
and Z.SEQREDE = Y.SEQREDE
and X.CODESPECIE = 'DEVREC'
and X.OBRIGDIREITO = 'D'
and X.DTAEMISSAO between to_date('01/11/2026', 'dd/mm/yyyy') and to_date('31/12/2026', 'dd/mm/yyyy')
and to_char(Z.SEQREDE) in (select regexp_substr(trim(XVI.COLUMN_VALUE), '^[0-9]+') from table(sys.odcivarchar2list('2553    LUA NOVA')) XVI)
order by Z.DESCRICAO, X.DTAEMISSAO, X.NROTITULO, X.NROPARCELA


