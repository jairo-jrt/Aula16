-- SELECT * FROM cadastro_produtos;
-- SELECT produto, `Preço Unitario` FROM cadastro_produtos;
/*
SELECT * FROM cadastro_produtos
WHERE `Preço Unitario` < 20;

SELECT * FROM cadastro_produtos
WHERE marca = 'logitech';

SELECT * FROM cadastro_produtos
WHERE marca = 'hashtag'
AND `preço unitario` > 25;

SELECT * FROM cadastro_produtos
WHERE `tipo do produto` = 'mouse'
AND (marca = 'logitech' OR marca = 'multilaser')
ORDER BY `preço unitario` ASC; -- DESC
*/

/*
-- ATIVIDADE 1
SELECT * FROM materiais_construcao;

SELECT produto, preco FROM materiais_construcao;
*/

/*
-- ATIVIDADE 2
SELECT * FROM materiais_construcao
WHERE categoria = 'cimento';

SELECT * FROM materiais_construcao
WHERE preco > 200;
*/

/*
-- ATIVIDADE 3

SELECT * FROM materiais_construcao
WHERE categoria = 'agregado'
AND preco > 200
ORDER BY preco ASC;

SELECT * FROM materiais_construcao
WHERE categoria = 'cimento'
AND quantidade_vendida > 3000
ORDER BY quantidade_vendida ASC;

SELECT * FROM materiais_construcao
WHERE (fornecedor = 'local' OR fornecedor = 'votoran')
ORDER BY fornecedor ASC;
*/

-- CHAVE PRIMÁRIA
ALTER TABLE tb_usuarios
MODIFY COLUMN id_usuario INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (id_usuario);

ALTER TABLE tb_livros
MODIFY COLUMN id_livro INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (id_livro);

ALTER TABLE tb_alugados
MODIFY COLUMN id_aluguel INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (id_aluguel);

ALTER TABLE tb_itens_alugados
MODIFY COLUMN id_item INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (id_item);


-- CHAVE ESTRANGEIRA
ALTER TABLE tb_alugados
ADD CONSTRAINT fk_usuario
FOREIGN KEY (id_usuario) REFERENCES tb_usuarios(id_usuario);

ALTER TABLE tb_itens_alugados
ADD CONSTRAINT fk_aluguel
FOREIGN KEY (id_aluguel) REFERENCES tb_alugados(id_aluguel);

ALTER TABLE tb_itens_alugados
ADD CONSTRAINT fk_livrotb_alugados
FOREIGN KEY (id_livro) REFERENCES tb_livros(id_livro);


