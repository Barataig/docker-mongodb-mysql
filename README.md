# 🐳 Ambiente de Banco de Dados - Docker Compose

Ambiente completo com MongoDB (NoSQL) e MySQL (Relacional) usando Docker Compose.

---

## 🚀 Início Rápido

```bash
# Subir todos os serviços
docker-compose up -d

# Verificar se está rodando
docker-compose ps
```

---

## 📋 Serviços Disponíveis

| Serviço | Porta | Descrição |
|---------|-------|-----------|
| MongoDB | 27017 | Banco NoSQL |
| MySQL | 3306 | Banco Relacional |
| Mongo Express | 8081 | Interface Web MongoDB |
| Adminer | 8080 | Interface Web MySQL |

---

## 🧪 Testes Rápidos

### MongoDB

```bash
# Acessar o shell do MongoDB
docker exec -it mongodb-server mongosh -u admin -p admin123
```

**Comandos dentro do shell:**
```javascript
// Usar banco de dados
use('app_database');

// Inserir documento
db.users.insertOne({ name: 'Teste', email: 'teste@email.com', created_at: new Date() });

// Listar documentos
db.users.find().pretty();

// Sair
exit
```

---

### MySQL

```bash
# Acessar o MySQL
docker exec -it mysql-server mysql -u root -p
# Senha: root123
```

**Comandos dentro do MySQL:**
```sql
USE app_database;
SHOW TABLES;
INSERT INTO users (name, email) VALUES ('Teste', 'teste@email.com');
SELECT * FROM users;
EXIT;
```

---

## 🌐 Interfaces Web

- **Mongo Express**: http://localhost:8081 (admin / admin123)
- **Adminer**: http://localhost:8080

---

## 🔄 Teste de Persistência

```bash
# 1. Subir ambiente
docker-compose up -d

# 2. Inserir dados de teste

# 3. Parar containers (mantém volumes)
docker-compose down

# 4. Subir novamente
docker-compose up -d

# 5. Verificar se dados persistiram
docker exec mysql-server mysql -u root -proot123 -e "USE app_database; SELECT * FROM users;"
docker exec mongodb-server mongosh -u admin -p admin123 --eval "db.getSiblingDB('app_database').users.find()"
```

---

## 🛠️ Comandos Úteis

```bash
# Ver logs
docker-compose logs -f

# Parar ambiente
docker-compose down

# Parar e remover tudo (incluindo dados!)
docker-compose down -v

# Reiniciar serviço específico
docker-compose restart mysql
```

---

## 📁 Estrutura

```
docker-compose.yml          # Configuração Docker
init-scripts/mysql/         # Scripts SQL iniciais
scripts/                    # Scripts de teste
```

---

## ⚙️ Configurações

### MongoDB
- **Usuário**: admin
- **Senha**: admin123
- **Database**: app_database

### MySQL
- **Root**: root123
- **Usuário**: appuser
- **Senha**: apppass123
- **Database**: app_database

---

## ✅ Verificação de Saúde

```bash
# MongoDB
docker exec mongodb-server mongosh --eval "db.adminCommand('ping')"

# MySQL
docker exec mysql-server mysqladmin ping
```
