# Guia de Gerência de Configuração

## 📋 Visão Geral

Este documento descreve as práticas de gerência de configuração adotadas no projeto Gov Hub BR, garantindo qualidade, rastreabilidade e manutenibilidade do código.

## 🏗️ Estratégia de Branches

O projeto utiliza uma estratégia baseada em **Git Flow** para organização de branches:

### Branches Principais

#### `main`
- **Propósito**: Código em produção
- **Proteção**: Requer aprovação de PR
- **Deploy**: Automático para produção

#### `develop`
- **Propósito**: Integração de desenvolvimento
- **Proteção**: Requer aprovação de PR
- **Deploy**: Ambiente de staging/desenvolvimento

### Branches de Trabalho

#### Feature Branches (`feature/*`)
```bash
# Criar nova funcionalidade
git checkout develop
git checkout -b feature/nome-da-funcionalidade

# Após desenvolvimento
git push origin feature/nome-da-funcionalidade
# Criar PR para develop
```

#### Hotfix Branches (`hotfix/*`)
```bash
# Correção urgente em produção
git checkout main
git checkout -b hotfix/descricao-do-problema

# Após correção
git push origin hotfix/descricao-do-problema
# Criar PR para main E develop
```

#### Release Branches (`release/*`)
```bash
# Preparar nova versão
git checkout develop
git checkout -b release/v1.2.0

# Finalizar e fazer merge para main e develop
```

## 🏷️ Versionamento Semântico

O projeto segue o padrão [Semantic Versioning 2.0.0](https://semver.org/lang/pt-BR/):

### Formato: MAJOR.MINOR.PATCH

- **MAJOR**: Mudanças incompatíveis na API
- **MINOR**: Novas funcionalidades compatíveis
- **PATCH**: Correções de bugs compatíveis

### Exemplos
```
v1.0.0 → v2.0.0  (mudança incompatível)
v1.0.0 → v1.1.0  (nova funcionalidade)
v1.0.0 → v1.0.1  (correção de bug)
```

### Criando Novas Versões

Use o script de versionamento:

```bash
# Correção de bug
./scripts/version.sh patch "Correção de bug XYZ"

# Nova funcionalidade
./scripts/version.sh minor "Adiciona funcionalidade ABC"

# Mudança incompatível
./scripts/version.sh major "Refatoração completa"
```

O script irá:
1. Validar o estado do repositório
2. Incrementar a versão
3. Criar a tag
4. Fazer push (se confirmado)
5. Disparar workflow de release

## 📝 Padrão de Commits

Seguimos o padrão [Conventional Commits](https://www.conventionalcommits.org/pt-br/):

### Formato
```
<tipo>(<escopo>): <descrição>

[corpo opcional]

[rodapé opcional]
```

### Tipos Principais

- `feat`: Nova funcionalidade
- `fix`: Correção de bug
- `docs`: Alterações na documentação
- `style`: Formatação, espaçamento (sem mudança de código)
- `refactor`: Refatoração de código
- `test`: Adição ou correção de testes
- `chore`: Tarefas de manutenção

### Exemplos

```bash
feat: adiciona seção de dashboards interativos

fix: corrige erro de renderização no mobile

docs: atualiza guia de instalação

refactor: reorganiza estrutura de componentes
```

## 🔄 Releases Automáticas

### Como Funciona

1. **Criação de Tag**: Quando uma tag é criada e enviada ao repositório
2. **Workflow Acionado**: GitHub Actions detecta a nova tag
3. **Changelog Gerado**: Baseado nos commits desde a última versão
4. **Release Criada**: Com notas de release automáticas

### Estrutura do Changelog

```markdown
## [1.2.0] - 2024-10-21

### 🚀 Novas Funcionalidades
- feat: adiciona dashboard de métricas

### 🐛 Correções
- fix: corrige bug de autenticação

### 📚 Documentação
- docs: atualiza guia de contribuição
```

## 🔒 Segurança e Qualidade

### Dependabot

Configurado para atualizar dependências automaticamente:
- **Python**: Diariamente às 9h (horário de Brasília)
- **Node.js**: Diariamente às 9h
- **GitHub Actions**: Semanalmente às segundas

### Análise de Segurança

#### CodeQL
- Análise estática de código
- Detecção de vulnerabilidades
- Execução: Push, PR e diariamente

#### Verificação de Dependências
- Scan de vulnerabilidades conhecidas
- Relatórios de segurança
- Verificação de licenças

## ⚙️ CI/CD

### Workflows Principais

#### Build e Deploy
- **Trigger**: Push em `main`, `develop` ou PR
- **Ações**:
  - Validação de configuração
  - Build da documentação
  - Testes automatizados
  - Deploy (se em main)

#### Segurança
- **Trigger**: Push, PR, agendado
- **Ações**:
  - Análise CodeQL
  - Scan de dependências
  - Verificação de licenças

#### Release
- **Trigger**: Criação de tag
- **Ações**:
  - Geração de changelog
  - Criação de release
  - Notificações

## 🛡️ Proteção de Branches

### Configurações Recomendadas

**Branch `main`:**
- ✅ Requer aprovação de pelo menos 1 reviewer
- ✅ Requer status checks (build, testes)
- ✅ Requer branch atualizada antes do merge
- ❌ Não permite force push
- ❌ Não permite deleção

**Branch `develop`:**
- ✅ Requer aprovação de pelo menos 1 reviewer
- ✅ Requer status checks (build)
- ✅ Requer branch atualizada antes do merge
- ❌ Não permite force push

## 📊 Boas Práticas

### Para Commits
1. Use mensagens claras e descritivas
2. Siga o padrão Conventional Commits
3. Commit mudanças relacionadas juntas
4. Evite commits muito grandes

### Para Pull Requests
1. Crie PR da feature branch para `develop`
2. Inclua descrição clara das mudanças
3. Referencie issues relacionadas
4. Aguarde revisão antes do merge

### Para Releases
1. Use versionamento semântico
2. Documente breaking changes
3. Teste antes de criar a tag
4. Use o script de versionamento

## 🔧 Ferramentas

### Scripts Disponíveis

#### `scripts/version.sh`
Gerencia versionamento semântico
```bash
./scripts/version.sh [major|minor|patch] "mensagem"
```

#### `scripts/create-retroactive-tags.sh`
Cria tags retroativas (uso avançado)
```bash
./scripts/create-retroactive-tags.sh --dry-run
```

## 📚 Recursos Adicionais

- [Git Flow](https://nvie.com/posts/a-successful-git-branching-model/)
- [Semantic Versioning](https://semver.org/lang/pt-BR/)
- [Conventional Commits](https://www.conventionalcommits.org/pt-br/)
- [GitHub Flow](https://guides.github.com/introduction/flow/)

## 🤝 Contribuindo

Para contribuir com melhorias neste processo:
1. Abra uma issue para discussão
2. Proponha mudanças via PR
3. Documente alterações no processo

---

**Mantido por**: Comunidade Gov Hub BR  
**Última atualização**: Consulte histórico do Git
