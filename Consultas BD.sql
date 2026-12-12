USE SGQNC;

-- Consulta 1 - Consultar inspeções realizadas
SELECT
    I.idInspecao,
    I.data,
    A.referencia AS ReferenciaArtigo,
    A.nome AS NomeArtigo,
    R.nome AS Responsavel,
    I.resultado
FROM Inspecao I
INNER JOIN Artigo A ON I.idArtigo = A.idArtigo
INNER JOIN Responsavel R ON I.idResponsavel = R.idResponsavel
ORDER BY I.data DESC;

-- Consulta 2 - Consultar defeitos registados
SELECT
    D.idDefeito,
    D.descricao,
    D.gravidade,
    I.idInspecao,
    A.referencia AS ReferenciaArtigo,
    A.nome AS NomeArtigo
FROM Defeito D
INNER JOIN Inspecao I ON D.idInspecao = I.idInspecao
INNER JOIN Artigo A ON I.idArtigo = A.idArtigo
ORDER BY D.idDefeito;

-- Consulta 3 - Consultar não conformidades
SELECT
    NC.idNaoConformidade,
    NC.descricao,
    NC.dataAbertura,
    NC.estado,
    R.nome AS Responsavel
FROM NaoConformidade NC
INNER JOIN Responsavel R ON NC.idResponsavel = R.idResponsavel
ORDER BY NC.dataAbertura DESC;

-- Consulta 4 - Consultar ações corretivas
SELECT
    AC.idAcao,
    AC.descricao,
    AC.data,
    AC.prazo,
    AC.estado,
    R.nome AS Responsavel,
    NC.idNaoConformidade
FROM AcaoCorretiva AC
INNER JOIN Responsavel R ON AC.idResponsavel = R.idResponsavel
INNER JOIN NaoConformidade NC ON AC.idNaoConformidade = NC.idNaoConformidade
ORDER BY AC.prazo;

-- Consulta 5 - Consultar resultados dos critérios de qualidade
SELECT
    I.idInspecao,
    I.data,
    A.referencia AS ReferenciaArtigo,
    C.nome AS CriterioQualidade,
    IC.resultado
FROM InspecaoCriterio IC
INNER JOIN Inspecao I ON IC.idInspecao = I.idInspecao
INNER JOIN Artigo A ON I.idArtigo = A.idArtigo
INNER JOIN CriterioQualidade C ON IC.idCriterio = C.idCriterio
ORDER BY I.idInspecao, C.idCriterio;

-- Consulta 6 - Consultar não conformidades abertas
SELECT
    NC.idNaoConformidade,
    NC.descricao,
    NC.dataAbertura,
    NC.estado,
    R.nome AS Responsavel
FROM NaoConformidade NC
INNER JOIN Responsavel R ON NC.idResponsavel = R.idResponsavel
WHERE NC.estado = 'Aberta'
ORDER BY NC.dataAbertura DESC;

-- Consulta 7 - Consultar ações corretivas em atraso
SELECT
    AC.idAcao,
    AC.descricao,
    AC.prazo,
    AC.estado,
    R.nome AS Responsavel,
    NC.idNaoConformidade
FROM AcaoCorretiva AC
INNER JOIN Responsavel R ON AC.idResponsavel = R.idResponsavel
INNER JOIN NaoConformidade NC ON AC.idNaoConformidade = NC.idNaoConformidade
WHERE AC.prazo < CURDATE()
AND AC.estado <> 'Concluida'
ORDER BY AC.prazo;

-- Consulta 8 - Contar não conformidades por estado
SELECT
    estado,
    COUNT(*) AS TotalNaoConformidades
FROM NaoConformidade
GROUP BY estado
ORDER BY TotalNaoConformidades DESC;

-- Consulta 9 - Contar defeitos por gravidade
SELECT
    gravidade,
    COUNT(*) AS TotalDefeitos
FROM Defeito
GROUP BY gravidade
ORDER BY TotalDefeitos DESC;

-- Consulta 10 - Identificar artigos com mais defeitos
SELECT
    A.idArtigo,
    A.referencia,
    A.nome,
    COUNT(D.idDefeito) AS TotalDefeitos
FROM Artigo A
INNER JOIN Inspecao I ON A.idArtigo = I.idArtigo
INNER JOIN Defeito D ON I.idInspecao = D.idInspecao
GROUP BY A.idArtigo, A.referencia, A.nome
ORDER BY TotalDefeitos DESC;
