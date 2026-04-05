db = db.getSiblingDB('appdb');
 
// Cria usuário específico para a aplicação
db.createUser({
  user: 'appuser',
  pwd: 'apppass123',
  roles: [{ role: 'readWrite', db: 'appdb' }]
});
 
// Cria coleção de exemplo com documentos iniciais
db.createCollection('usuarios');
 
db.usuarios.insertMany([
  {
    nome: 'Alice Silva',
    email: 'alice@exemplo.com',
    idade: 28,
    cidade: 'São Paulo',
    criadoEm: new Date()
  },
  {
    nome: 'Bruno Costa',
    email: 'bruno@exemplo.com',
    idade: 34,
    cidade: 'Rio de Janeiro',
    criadoEm: new Date()
  },
  {
    nome: 'Carla Mendes',
    email: 'carla@exemplo.com',
    idade: 22,
    cidade: 'Belo Horizonte',
    criadoEm: new Date()
  }
]);
 
print('✅ MongoDB inicializado com sucesso!');
print('   Banco: appdb');
print('   Coleção: usuarios (' + db.usuarios.countDocuments() + ' documentos inseridos)');