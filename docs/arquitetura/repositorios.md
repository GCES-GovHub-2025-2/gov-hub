# Arquitetura de Repositórios

## 📋 Visão Geral

O projeto Gov Hub BR está organizado em múltiplos repositórios especializados, cada um com responsabilidades específicas. Esta arquitetura modular facilita o desenvolvimento, manutenção e escalabilidade do projeto.

## 🏗️ Estrutura de Repositórios

```
GovHub-br/
├── gov-hub/                    📚 Documentação
├── data-application-gov-hub/   🔄 Processamento de Dados
├── gov-hub-frontend/          🖥️ Interface Web (se existente)
└── gov-hub-api/               🔌 API (se existente)
```

## 📚 Repositório de Documentação

### `gov-hub`

**Propósito**: Site de documentação pública do projeto

**Tecnologias**:
- MkDocs Material
- Python 3.11+
- Docker

**Conteúdo**:
- Site de documentação
- Tutoriais e guias
- Documentação da arquitetura
- Guias de contribuição

**Como Contribuir**:
```bash
git clone git@github.com:GovHub-br/gov-hub.git
cd gov-hub
docker-compose up -d
# Acesse http://localhost:8000
```

**Deploy**: Automático via GitHub Pages quando há push em `main`

## 🔄 Repositório de Processamento

### `data-application-gov-hub`

**Propósito**: Aplicação principal de ETL e processamento de dados

**Tecnologias**:
- Python
- Apache Airflow
- PostgreSQL
- Docker

**Conteúdo**:
- Pipelines de dados (DAGs do Airflow)
- Transformações e modelagem (DBT)
- Scripts de processamento
- Configurações de ambiente

**Configuração**:
```bash
git clone git@github.com:GovHub-br/data-application-gov-hub.git
cd data-application-gov-hub

# Configure as variáveis de ambiente
cp .env.example .env
# Edite o .env com suas configurações

# Inicie os serviços
docker-compose up -d
```

**Variáveis de Ambiente**: Consulte o `.env.example` no repositório

## 🖥️ Repositório Frontend

### `gov-hub-frontend` (se existente)

**Propósito**: Interface web e dashboards interativos

**Tecnologias Esperadas**:
- React/Next.js
- TypeScript
- Tailwind CSS

**Conteúdo Esperado**:
- Componentes de UI
- Páginas e rotas
- Integração com API
- Dashboards e visualizações

## 🔌 Repositório API

### `gov-hub-api` (se existente)

**Propósito**: API REST para acesso aos dados

**Tecnologias Esperadas**:
- Python (FastAPI/Flask) ou Node.js
- PostgreSQL
- Redis para cache

**Conteúdo Esperado**:
- Endpoints da API
- Autenticação e autorização
- Validação de dados
- Documentação OpenAPI

## 🔄 Relacionamento entre Repositórios

```mermaid
graph TD
    A[gov-hub<br/>Documentação] -->|documenta| B[data-application-gov-hub]
    A -->|documenta| C[gov-hub-frontend]
    A -->|documenta| D[gov-hub-api]
    B -->|processa dados| E[(Banco de Dados)]
    D -->|acessa| E
    C -->|consome| D
    B -->|alimenta| C
```

## 📋 Responsabilidades

### Repositório de Documentação

- ✅ Documentação do projeto
- ✅ Tutoriais e guias
- ✅ Arquitetura geral
- ✅ Guias de contribuição
- ❌ Código da aplicação
- ❌ Configurações de ambiente específicas

### Repositório de Processamento

- ✅ Pipelines de dados (Airflow DAGs)
- ✅ Transformações (DBT)
- ✅ Scripts de ETL
- ✅ Configurações de ambiente (`.env.example`)
- ❌ Interface de usuário
- ❌ Documentação geral do projeto

### Repositório Frontend

- ✅ Interface de usuário
- ✅ Componentes visuais
- ✅ Integração com API
- ❌ Processamento de dados em larga escala
- ❌ Pipelines de ETL

### Repositório API

- ✅ Endpoints REST
- ✅ Lógica de negócio
- ✅ Autenticação
- ❌ Interface de usuário
- ❌ Processamento batch de dados

## 🔧 Configurações por Repositório

### Arquivos de Configuração de Ambiente

| Repositório | Arquivo | Conteúdo |
|-------------|---------|----------|
| `gov-hub` | Não aplicável | Usa configurações do MkDocs |
| `data-application-gov-hub` | `.env.example` | Conexões DB, Airflow, APIs |
| `gov-hub-frontend` | `.env.example` | URLs da API, chaves públicas |
| `gov-hub-api` | `.env.example` | Conexões DB, secrets |

### Docker Compose

Cada repositório possui seu próprio `docker-compose.yml` para:
- Desenvolvimento local
- Testes
- Ambientes isolados

## 🚀 Workflow de Desenvolvimento

### Trabalhando em Múltiplos Repositórios

#### Cenário 1: Mudança apenas em Documentação

```bash
# Trabalhe apenas no repositório gov-hub
cd gov-hub
git checkout -b docs/nova-secao
# Faça suas mudanças
git commit -m "docs: adiciona nova seção"
git push origin docs/nova-secao
```

#### Cenário 2: Nova Feature que Afeta Múltiplos Repos

```bash
# 1. Implemente a feature no backend
cd data-application-gov-hub
git checkout -b feature/nova-api
# Desenvolva e teste
git commit -m "feat: adiciona novo endpoint"

# 2. Atualize o frontend
cd ../gov-hub-frontend
git checkout -b feature/integra-nova-api
# Integre com o novo endpoint
git commit -m "feat: integra com novo endpoint"

# 3. Documente
cd ../gov-hub
git checkout -b docs/documenta-nova-feature
# Adicione documentação
git commit -m "docs: documenta nova feature"

# 4. Crie PRs em ordem
# - Backend primeiro
# - Frontend depois
# - Documentação por último
```

## 📝 Boas Práticas

### Organização

1. **Um Repositório = Uma Responsabilidade**
   - Não misture código de aplicação com documentação
   - Mantenha cada repositório focado

2. **Documentação Atualizada**
   - Documente mudanças significativas
   - Mantenha README atualizado
   - Atualize .env.example

3. **Configurações de Ambiente**
   - Nunca commite `.env`
   - Sempre atualize `.env.example`
   - Documente variáveis novas

### Versionamento

1. **Versionamento Independente**
   - Cada repositório tem sua própria versão
   - Siga SemVer em todos

2. **Compatibilidade**
   - Documente dependências entre repositórios
   - Mantenha matriz de compatibilidade

3. **Releases Coordenadas**
   - Para mudanças que afetam múltiplos repositórios
   - Comunique através de issues e PRs

## 🔍 Descobrindo Repositórios

### Lista Completa

Mantenha-se atualizado consultando:
- [Organização no GitHub](https://github.com/GovHub-br)
- [Documentação principal](https://govhub-br.github.io/gov-hub/)

### Novos Repositórios

Ao criar um novo repositório:
1. Siga o padrão de nomenclatura: `gov-hub-*`
2. Adicione README completo
3. Configure CI/CD
4. Atualize esta documentação
5. Adicione ao README principal

## 📚 Recursos Adicionais

- [Guia de Contribuição](../CONTRIBUTING.md)
- [Gerência de Configuração](contributing/gerencia-configuracao.md)
- [Versionamento](contributing/versionamento.md)

## 🤝 Contribuindo

Sugestões para melhorar a arquitetura? Abra uma issue ou PR!

---

**Mantido por**: Comunidade Gov Hub BR
