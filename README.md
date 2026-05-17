# Controle de Estoque da Estocadão

API REST desenvolvida com Kotlin Multiplatform, Ktor e Supabase para gerenciamento de produtos e estoque.

## Tecnologias utilizadas

* Kotlin Multiplatform
* Ktor
* Supabase (PostgreSQL)
* kotlinx.serialization

---

# Como executar o projeto

## Requisitos

Antes de executar o projeto, é necessário ter instalado:

* Java JDK 17+
* IntelliJ IDEA ou Android Studio
* Conta no Supabase
* Insomnia ou Postman para testar as rotas

---

# Configuração do banco de dados

1. Crie um projeto no Supabase.
2. Abra o SQL Editor.
3. Execute o arquivo:

```text
database/schema.sql
```

Esse arquivo irá criar:

* tabela `products`
* tabela `stock_items`
* view `stock_summary`

---

# Configuração das variáveis de ambiente

Na raiz do projeto, crie um arquivo `.env`.

Exemplo:

```env
SUPABASE_URL=https://seu-projeto.supabase.co
SUPABASE_KEY=sua_secret_key
```

Importante:

* utilize a SECRET KEY do Supabase
* não utilize a publishable key

---

# Executando o projeto

## Pelo IntelliJ / Android Studio

1. Abra o projeto.
2. Aguarde o Gradle finalizar a sincronização.
3. Configure as variáveis de ambiente:

   * `SUPABASE_URL`
   * `SUPABASE_KEY`
4. Execute a classe:

```text
ApplicationKt
```

---

## Pelo terminal

### Windows (PowerShell)

```powershell
$env:SUPABASE_URL="https://seu-projeto.supabase.co"
$env:SUPABASE_KEY="sua_secret_key"

./gradlew :server:run
```

### Linux / macOS

```bash
export SUPABASE_URL=https://seu-projeto.supabase.co
export SUPABASE_KEY=sua_secret_key

./gradlew :server:run
```

---

# Endereço da API

Após iniciar o servidor:

```text
http://127.0.0.1:8080
```

---

# Endpoints

## Produtos

| Método | Endpoint         | Descrição             |
| ------ | ---------------- | --------------------- |
| GET    | `/products`      | Listar produtos       |
| GET    | `/products/{id}` | Buscar produto por ID |
| POST   | `/products`      | Criar produto         |
| PUT    | `/products/{id}` | Atualizar produto     |
| DELETE | `/products/{id}` | Remover produto       |

---

## Estoque

| Método | Endpoint         | Descrição               |
| ------ | ---------------- | ----------------------- |
| GET    | `/stock`         | Listar estoque          |
| GET    | `/stock/{id}`    | Buscar item por ID      |
| POST   | `/stock`         | Criar item de estoque   |
| PUT    | `/stock/{id}`    | Atualizar item          |
| DELETE | `/stock/{id}`    | Remover item            |
| GET    | `/stock/summary` | Resumo total do estoque |

---

# Exemplos de requisição

## Criar produto

### POST `/products`

```json
{
  "name": "Notebook Dell Inspiron",
  "description": "Notebook com processador i7",
  "sku": "DELL-001",
  "category": "Eletrônicos"
}
```

---

## Criar item de estoque

### POST `/stock`

```json
{
  "product_id": "UUID_DO_PRODUTO",
  "quantity": 50,
  "unit_price": 4500.00,
  "location": "Corredor B"
}
```

---

## Resumo do estoque

### GET `/stock/summary`

Retorno esperado:

```json
[
  {
    "product_id": "uuid-do-produto",
    "product_name": "Notebook Dell Inspiron",
    "total_quantity": 90
  }
]
```