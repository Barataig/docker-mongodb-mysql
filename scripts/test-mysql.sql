-- ============================================
-- Script de teste para MySQL
-- ============================================

USE app_database;

-- Verificar tabelas existentes
SHOW TABLES;

-- Inserir novo registro de teste
INSERT INTO users (name, email) VALUES
    ('Ana Oliveira', 'ana.oliveira@email.com');

-- Consultar todos os usuários
SELECT * FROM users;

-- Contar registros
SELECT COUNT(*) as total_users FROM users;
