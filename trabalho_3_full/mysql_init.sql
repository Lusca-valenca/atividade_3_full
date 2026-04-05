-- mysql-init.sql — Script de inicialização do MySQL
-- Executado automaticamente na primeira inicialização do container

USE appdb;

-- --------------------------------------------------------
--  Tabela de usuários
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuarios (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  nome       VARCHAR(100)  NOT NULL,
  email      VARCHAR(150)  NOT NULL UNIQUE,
  idade      INT,
  cidade     VARCHAR(100),
  criado_em  DATETIME      DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
--  Tabela de produtos
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS produtos (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  nome        VARCHAR(150)   NOT NULL,
  preco       DECIMAL(10, 2) NOT NULL,
  estoque     INT            DEFAULT 0,
  criado_em   DATETIME       DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
--  Dados iniciais — Usuários
-- --------------------------------------------------------
INSERT INTO usuarios (nome, email, idade, cidade) VALUES
  ('Alice Silva',   'alice@exemplo.com',  28, 'São Paulo'),
  ('Bruno Costa',   'bruno@exemplo.com',  34, 'Rio de Janeiro'),
  ('Carla Mendes',  'carla@exemplo.com',  22, 'Belo Horizonte');

-- --------------------------------------------------------
--  Dados iniciais — Produtos
-- --------------------------------------------------------
INSERT INTO produtos (nome, preco, estoque) VALUES
  ('Notebook Pro',   4599.90, 15),
  ('Mouse Wireless',   89.90, 50),
  ('Teclado Mecânico', 299.90, 30);

SELECT '✅ MySQL inicializado com sucesso!' AS status;
SELECT CONCAT('   Tabela usuarios: ', COUNT(*), ' registros') AS info FROM usuarios
UNION ALL
SELECT CONCAT('   Tabela produtos: ', COUNT(*), ' registros') FROM produtos;