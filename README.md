# FinControl

Aplicação web de finanças pessoais para registrar receitas e despesas e acompanhar o saldo de cada mês.

**[Acessar a aplicação](https://sistema-controle-financeiro.pages.dev)**

> A API fica no plano gratuito do Render. O primeiro acesso do dia pode demorar um pouco enquanto o servidor é iniciado.

![Dashboard do FinControl](docs/img/dashboard.png)

## Funcionalidades

- Cadastro de usuário, login e redefinição de senha com token que expira em 30 minutos
- Cadastro, edição e exclusão de receitas, despesas e categorias
- Filtro de lançamentos por período
- Dashboard com receitas, despesas, saldo, gráfico e transações recentes, por mês e ano
- Encerramento da sessão após 1 hora de inatividade
- Layout adaptado para celular

## Tecnologias

| Camada | Tecnologias |
|---|---|
| Backend | Java 21, Spring Boot 3.4, Spring Data JPA, Hibernate, Maven |
| Banco de dados | PostgreSQL (Supabase) |
| Senhas | Hash com BCrypt |
| Frontend | HTML, CSS, JavaScript puro, Chart.js |
| Deploy | Docker e Render (API), Cloudflare Pages (frontend) |
| Monitoramento | UptimeRobot, pelo endpoint `/api/health` |

## Arquitetura

O frontend consome uma API REST organizada em camadas:

```
controller  →  service  →  repository  →  PostgreSQL
```

```
├── back-end/controle-financeiro/controle-financeiro
│   ├── Dockerfile
│   └── src/main/java/com/controlefinanceiro/controle_financeiro
│       ├── config        # CORS, codificação de senha e usuário inicial
│       ├── controller    # endpoints REST
│       ├── model         # entidades e DTOs
│       ├── repository    # acesso a dados com Spring Data JPA
│       └── service       # regras de negócio
├── database              # script de criação das tabelas
└── front-end             # telas em HTML, CSS e JavaScript
```

## Principais endpoints

| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/auth/cadastro` | Cadastra um usuário |
| POST | `/api/auth/login` | Faz login |
| POST | `/api/auth/esqueci-senha` | Inicia a redefinição de senha |
| POST | `/api/auth/redefinir-senha` | Define a nova senha |
| GET, POST | `/api/receitas` | Lista e cadastra receitas |
| GET, PUT, DELETE | `/api/receitas/{id}` | Consulta, edita e exclui uma receita |
| GET, POST | `/api/despesas` | Lista e cadastra despesas |
| GET, PUT, DELETE | `/api/despesas/{id}` | Consulta, edita e exclui uma despesa |
| GET, POST | `/api/categorias` | Lista e cadastra categorias |
| GET, PUT, DELETE | `/api/categorias/{id}` | Consulta, edita e exclui uma categoria |
| GET | `/api/health` | Verifica se a API está no ar |

## Como rodar localmente

**Pré-requisitos:** Java 21, PostgreSQL e um servidor de arquivos estáticos, como a extensão Live Server do VS Code.

**1. Clone o repositório e crie o banco**

```bash
git clone https://github.com/JeffersonCCosta/sistema-controle-financeiro.git
cd sistema-controle-financeiro
createdb -U postgres fincontrol
psql -U postgres -d fincontrol -f database/schema.sql
```

**2. Defina as variáveis de ambiente**

| Variável | Exemplo |
|---|---|
| `DB_URL` | `jdbc:postgresql://localhost:5432/fincontrol` |
| `DB_USER` | `postgres` |
| `DB_PASS` | senha do seu banco local |
| `EMAIL_USER`, `EMAIL_PASS`, `RESEND_API_KEY` | qualquer valor; o envio de e-mail está desativado |

**3. Inicie a API**

```bash
cd back-end/controle-financeiro/controle-financeiro
./mvnw spring-boot:run
```

A API responde em `http://localhost:8080`. No Windows, use `mvnw.cmd spring-boot:run`.

**4. Abra o frontend**

Em `Login/login.js`, `Login/reset-password.js` e `Registrar/registrar.js`, troque o valor de `BASE_URL` por `http://localhost:8080`. Depois, sirva a pasta `front-end` na porta 5500 e acesse `http://localhost:5500/Login/login.html`.

Use `localhost`, e não `127.0.0.1`: é assim que as demais telas identificam o ambiente local.

## Telas

| Login | Despesas |
|---|---|
| ![Tela de login](docs/img/login.png) | ![Tela de despesas](docs/img/despesas.png) |

*As imagens usam dados fictícios.*

## Próximos passos

- [ ] Autenticação das requisições com Spring Security e JWT
- [ ] Testes automatizados com JUnit e Mockito
- [ ] Documentação da API com Swagger/OpenAPI
- [ ] Envio do link de redefinição de senha por e-mail
- [ ] Relatórios financeiros
- [ ] Despesas recorrentes e compras parceladas

## Autor

**Jefferson Cristino da Costa**
[LinkedIn](https://www.linkedin.com/in/jefferson-costa-0205/) · [GitHub](https://github.com/JeffersonCCosta) · [Portfólio](https://jeffersonccosta.github.io/Portfolio-Jefferson-Costa/)
