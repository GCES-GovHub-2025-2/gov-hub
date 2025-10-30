# Estrutura do Projeto

## 📋 Visão Geral

Este documento descreve a organização e estrutura de arquivos do projeto Gov Hub BR, explicando o propósito de cada diretório e arquivo principal.

## 🗂️ Estrutura de Diretórios

```
gov-hub/
├── .github/                    # Configurações do GitHub
│   ├── workflows/             # GitHub Actions (CI/CD)
│   ├── ISSUE_TEMPLATE/        # Templates de issues
│   ├── PULL_REQUEST_TEMPLATE/ # Templates de PR
│   └── dependabot.yml         # Configuração do Dependabot
│
├── docs/                      # Documentação do projeto
│   ├── contributing/          # Guias de contribuição
│   ├── arquitetura/           # Documentação técnica
│   └── ...                    # Outras seções
│
├── material/                  # Tema MkDocs Material
│   └── templates/             # Templates customizados
│
├── scripts/                   # Scripts auxiliares
│   ├── version.sh            # Gerenciamento de versões
│   └── create-retroactive-tags.sh
│
├── .gitignore                # Arquivos ignorados pelo Git
├── CODE_OF_CONDUCT.md        # Código de conduta
├── CONTRIBUTING.md           # Guia de contribuição
├── docker-compose.yml        # Configuração Docker Compose
├── Dockerfile               # Imagem Docker
├── LICENSE                  # Licença do projeto
├── mkdocs.yml              # Configuração MkDocs
├── package.json            # Dependências Node.js
├── pyproject.toml          # Configuração Python
├── README.md               # Documentação principal
└── requirements.txt        # Dependências Python
```

## 📁 Diretórios Principais

### `.github/`

Configurações e automações do GitHub.

#### `workflows/`
Workflows do GitHub Actions:

- `deploy.yml` - Build e deploy da documentação
- `security.yml` - Análise de segurança
- `release.yml` - Criação automática de releases

#### `ISSUE_TEMPLATE/`
Templates para issues:

- `bug_report.yml` - Relatório de bugs
- `feature_request.yml` - Solicitação de features
- `documentation.yml` - Melhorias de documentação
- `config.yml` - Configuração dos templates

#### `PULL_REQUEST_TEMPLATE/`
Templates para Pull Requests:

- `feature_template.md` - Template para novas features

#### Outros Arquivos
- `dependabot.yml` - Configuração de atualizações automáticas
- `BRANCH_PROTECTION.md` - Guia de proteção de branches

### `docs/`

Conteúdo da documentação do projeto.

```
docs/
├── contributing/              # Guias para contribuidores
│   ├── gerencia-configuracao.md
│   ├── versionamento.md
│   └── padroes-codigo.md
│
├── arquitetura/              # Documentação técnica
│   ├── repositorios.md
│   └── estrutura-projeto.md
│
└── ...                       # Outras seções específicas
```

**Organização:**
- Um arquivo `.md` por tópico
- Diretórios para agrupar temas relacionados
- Imagens em subpastas `images/`
- Exemplos de código em `examples/`

### `material/`

Customizações do tema MkDocs Material.

**Conteúdo:**
- Templates customizados
- Ícones e assets
- Configurações de estilo

**Nota:** Este diretório contém arquivos do tema base. Evite modificar diretamente.

### `scripts/`

Scripts auxiliares para automação e manutenção.

**Scripts disponíveis:**

| Script | Propósito | Uso |
|--------|-----------|-----|
| `version.sh` | Gerenciamento de versões | `./scripts/version.sh patch "msg"` |
| `create-retroactive-tags.sh` | Tags retroativas | `./scripts/create-retroactive-tags.sh` |

**Convenções:**
- Sempre com shebang (`#!/bin/bash`)
- Documentação no início do arquivo
- Permissão de execução (`chmod +x`)

## 📄 Arquivos de Configuração

### `mkdocs.yml`

Configuração principal do MkDocs:

```yaml
site_name: Gov Hub BR
site_description: Documentação do projeto
site_url: https://govhub-br.github.io/gov-hub/

theme:
  name: material
  language: pt-BR
  
nav:
  - Home: index.md
  - Contribuindo:
    - contributing/gerencia-configuracao.md
    - contributing/versionamento.md
```

**O que configurar:**
- Nome e descrição do site
- Tema e aparência
- Estrutura de navegação
- Plugins e extensões
- Features do tema

### `docker-compose.yml`

Configuração do ambiente Docker:

```yaml
version: '3.8'

services:
  govhub-docs:
    build: .
    ports:
      - "8000:8000"
    volumes:
      - ./docs:/docs/docs:ro
      - ./mkdocs.yml:/docs/mkdocs.yml:ro
```

**Serviços:**
- `govhub-docs` - Servidor de documentação
- `govhub-dev` - Ambiente de desenvolvimento (profile dev)

### `Dockerfile`

Imagem Docker para a documentação:

```dockerfile
FROM python:3.11-alpine

WORKDIR /docs

COPY requirements.txt .
RUN pip install -r requirements.txt

EXPOSE 8000

CMD ["mkdocs", "serve", "--dev-addr=0.0.0.0:8000"]
```

### `package.json`

Dependências Node.js (do tema MkDocs Material):

```json
{
  "name": "mkdocs-material",
  "version": "9.5.50",
  "dependencies": {
    "clipboard": "^2.0.11",
    "rxjs": "^7.8.1"
  }
}
```

**Nota:** Geralmente não precisa ser modificado.

### `requirements.txt`

Dependências Python:

```txt
jinja2~=3.0
markdown~=3.2
mkdocs~=1.6
mkdocs-material-extensions~=1.3
pygments~=2.16
pymdown-extensions~=10.2
```

**Como atualizar:**
```bash
pip install -r requirements.txt
pip freeze > requirements.txt  # Apenas se necessário
```

### `pyproject.toml`

Configuração do projeto Python:

```toml
[project]
name = "mkdocs-material"
dynamic = ["version"]

[tool.black]
line-length = 88

[tool.isort]
profile = "black"
```

## 📝 Arquivos de Documentação

### `README.md`

Documentação principal do projeto:

**Estrutura recomendada:**
1. Título e descrição
2. Badges (build, coverage, etc)
3. Instalação e configuração
4. Uso básico
5. Contribuindo
6. Licença e contato

### `CONTRIBUTING.md`

Guia de contribuição:

**Conteúdo:**
- Como contribuir
- Padrões de código
- Processo de PR
- Contatos

### `CODE_OF_CONDUCT.md`

Código de conduta da comunidade:

**Define:**
- Comportamentos esperados
- Comportamentos inaceitáveis
- Processo de denúncia

### `LICENSE`

Licença do projeto (MIT):

**Importante:**
- Define direitos de uso
- Proteção legal
- Não modificar sem consulta

## 🔧 Arquivos de Sistema

### `.gitignore`

Arquivos ignorados pelo Git:

```gitignore
# Build
site/

# Documentos temporários
PR_DESCRIPTION.md
IMPLEMENTATION_*.md

# Python
__pycache__/
*.pyc
.venv/

# Node
node_modules/

# IDE
.vscode/
.idea/
```

**Categorias:**
- Artefatos de build
- Arquivos temporários
- Dependências
- Configurações de IDE
- Arquivos de ambiente

## 🎯 Boas Práticas

### Organização de Arquivos

1. **Um propósito por arquivo**
   - Cada arquivo tem responsabilidade única
   - Nomes descritivos
   - Tamanho gerenciável

2. **Hierarquia clara**
   - Diretórios por tema
   - Profundidade máxima de 3-4 níveis
   - README em cada diretório importante

3. **Nomenclatura consistente**
   - `kebab-case.md` para documentação
   - `snake_case.py` para Python
   - Sem espaços ou caracteres especiais

### Documentação

1. **Mantenha atualizado**
   - Documente mudanças significativas
   - Atualize ao modificar código
   - Revise periodicamente

2. **Seja claro e conciso**
   - Linguagem simples
   - Exemplos práticos
   - Links para recursos

3. **Use estrutura consistente**
   - Headers hierárquicos
   - Listas e tabelas
   - Blocos de código com linguagem

## 📊 Fluxo de Trabalho

### Adicionando Nova Documentação

```bash
# 1. Crie o arquivo na pasta apropriada
touch docs/contributing/novo-guia.md

# 2. Adicione ao mkdocs.yml
nav:
  - Contribuindo:
    - contributing/novo-guia.md

# 3. Teste localmente
docker-compose up -d
# Acesse http://localhost:8000

# 4. Commit e PR
git add docs/contributing/novo-guia.md mkdocs.yml
git commit -m "docs: adiciona guia de X"
```

### Modificando Estrutura

1. Discuta mudanças significativas via issue
2. Mantenha compatibilidade com links existentes
3. Atualize referências
4. Documente no changelog

## 🔍 Troubleshooting

### Problemas Comuns

**Build falha:**
```bash
# Verifique dependências
pip install -r requirements.txt

# Teste build local
mkdocs build --verbose
```

**Links quebrados:**
```bash
# Verifique links
mkdocs build --strict
```

**Docker não inicia:**
```bash
# Rebuild
docker-compose build --no-cache
docker-compose up -d
```

## 📚 Recursos Adicionais

- [MkDocs Documentation](https://www.mkdocs.org/)
- [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/)
- [Docker Documentation](https://docs.docker.com/)

---

**Mantido por**: Comunidade Gov Hub BR
