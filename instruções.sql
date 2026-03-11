-- Questão 01. Crie uma relação a partir da união das tabelas student e takes.
SELECT 
    a.id, 
    a.nome, 
    b.curso, 
    b.nota
FROM student a
LEFT JOIN takes b ON a.id = b.id;

-- Questão 2. Contar a quantidade de cursos realizados pelos alunos do departamento de Civil Eng. 
SELECT 
    a.id, 
    a.nome, 
    COUNT(b.curso) AS qtd_cursos
FROM student a
JOIN takes b ON a.id = b.id
WHERE a.depto = 'Civil Eng.'
GROUP BY a.id, a.nome
ORDER BY qtd_cursos DESC;

-- Questão 3. Criar uma view chamada 'civil_eng_students' a partir da relação construída na Questão 2.
CREATE VIEW civil_eng_students AS
SELECT TOP 100 PERCENT
    a.id, 
    a.nome, 
    COUNT(b.curso) AS qtd_cursos
FROM student a
JOIN takes b ON a.id = b.id
WHERE a.depto = 'Civil Eng.'
GROUP BY a.id, a.nome
ORDER BY qtd_cursos DESC;
