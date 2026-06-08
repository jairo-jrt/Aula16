-- ATIVIDADE 1

ALTER TABLE tb_pedidos
ADD CONSTRAINT fk_cliente
FOREIGN KEY (codigo_cliente) REFERENCES tb_clientes(codigo_cliente);

ALTER TABLE tb_itens
ADD CONSTRAINT fk_produto
FOREIGN KEY (codigo_produto) REFERENCES tb_produtos(codigo_produto);

ALTER TABLE tb_itens
ADD CONSTRAINT fk_pedido
FOREIGN KEY (codigo_pedido) REFERENCES tb_pedidos(codigo_pedido);
-------------------------------------------------------------------
SELECT
	tb_clientes.*,
	tb_pedidos.codigo_pedido, tb_pedidos.data_pedido, tb_pedidos.valor,
	tb_itens.quantidade,
    tb_produtos.produto, tb_produtos.categoria
FROM 
	tb_clientes
JOIN
	tb_pedidos ON tb_pedidos.codigo_cliente = tb_clientes.codigo_cliente
JOIN
	tb_itens ON tb_itens.codigo_pedido = tb_pedidos.codigo_pedido
JOIN
	tb_produtos ON tb_produtos.codigo_produto = tb_itens.codigo_produto
WHERE
	tb_clientes.cidade = 'Sao Paulo';
	
