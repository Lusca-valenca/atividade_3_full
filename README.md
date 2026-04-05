# 🐳 Docker Compose — MongoDB + MySQL

Ambiente com dois bancos de dados, rede compartilhada, volumes de persistência e interfaces web.


## 🚀 Subindo o ambiente

```bash
docker compose up -d
docker compose logs -f
docker compose ps
```

---

Interfaces Web

    Serviço        URL                  Usuário     Senha    

| Mongo Express | http://localhost:8081 | admin   | admin123 |
| phpMyAdmin    | http://localhost:8080 | root    | root123  |

---


Parando

```bash
# Para (preserva dados)
docker compose down

# Para e remove volumes (apaga dados!)
docker compose down -v
