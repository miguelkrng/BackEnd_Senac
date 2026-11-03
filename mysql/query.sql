CREATE TABLE clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(50) NOT NULL UNIQUE,
  criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  produto VARCHAR(100) NOT NULL,
  valor DECIMAL (10,2) NOT NULL,
  data_pedido DATE DEFAULT (CURRENT_DATE),
  CONSTRAINT fk_clientes FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO clientes (nome, email) VALUES
  ('rafael lange', 'cellbit@gmail.com'),
  ('gabriel cattuzo', 'bagi@gmail.com');

INSERT INTO pedidos (cliente_id, produto, valor) VALUES
  (1, 'dados de rpg', 20.00),
  (1, 'livro Ordem Paranormal', 200.00),
  (2, 'diário de deus', 999.99),
  (2, 'sinalizador', 35.00),
  (1, 'taça de vidro', 40.00);

SELECT  * FROM clientes;
SELECT * FROM pedidos;

-- DDL (data definer language) create, alter, drop, TRUNCATE
-- dml (data modifier language) insert, select, delete
-- drop apaga a tabela e tudo dentro dela 
-- truncate apaga só os dados dentro da tabela 🤔