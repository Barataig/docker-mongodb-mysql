-- ============================================
-- Script de inicialização do MySQL
-- Executado automaticamente na primeira vez
-- ============================================

-- Seleciona o banco de dados
USE app_database;

-- Cria uma tabela de exemplo
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insere dados de exemplo
INSERT INTO users (name, email) VALUES
    ('João Silva', 'joao.silva@email.com'),
    ('Maria Santos', 'maria.santos@email.com'),
    ('Pedro Costa', 'pedro.costa@email.com');
