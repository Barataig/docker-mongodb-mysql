// ============================================
// Script de teste para MongoDB
// ============================================

// Conectar ao banco de dados
use('app_database');

// Criar coleção de exemplo se não existir
db.createCollection('users');

// Inserir documentos de teste
db.users.insertMany([
    {
        name: 'João Silva',
        email: 'joao.silva@email.com',
        age: 30,
        created_at: new Date()
    },
    {
        name: 'Maria Santos',
        email: 'maria.santos@email.com',
        age: 28,
        created_at: new Date()
    },
    {
        name: 'Pedro Costa',
        email: 'pedro.costa@email.com',
        age: 35,
        created_at: new Date()
    }
]);

// Consultar dados inseridos
print('\n=== Usuários inseridos ===');
db.users.find().forEach(printjson);

print('\n=== Teste concluído com sucesso! ===');
