# Configuração de Proteção de Branches

Este documento descreve as configurações recomendadas para proteção de branches no repositório Gov Hub BR.

## Branches Principais

### Branch `main`
- **Proteção obrigatória**: ✅
- **Require pull request reviews**: ✅ (1 reviewer)
- **Dismiss stale PR approvals when new commits are pushed**: ✅
- **Require status checks to pass before merging**: ✅
- **Require branches to be up to date before merging**: ✅
- **Required status checks**:
  - `build` (GitHub Actions)
  - `security` (GitHub Actions)
- **Restrict pushes that create files**: ❌
- **Allow force pushes**: ❌
- **Allow deletions**: ❌

### Branch `develop`
- **Proteção obrigatória**: ✅
- **Require pull request reviews**: ✅ (1 reviewer)
- **Dismiss stale PR approvals when new commits are pushed**: ✅
- **Require status checks to pass before merging**: ✅
- **Require branches to be up to date before merging**: ✅
- **Required status checks**:
  - `build` (GitHub Actions)
- **Restrict pushes that create files**: ❌
- **Allow force pushes**: ❌
- **Allow deletions**: ❌

## Branches de Feature

### Padrão de Nomenclatura
- `feature/nome-da-funcionalidade`
- `feature/correcao-bug`
- `feature/melhoria-docs`

### Proteções
- **Proteção obrigatória**: ❌
- **Require pull request reviews**: ✅ (1 reviewer)
- **Require status checks to pass before merging**: ✅

## Branches de Release

### Padrão de Nomenclatura
- `release/v1.0.0`
- `release/v1.1.0`

### Proteções
- **Proteção obrigatória**: ✅
- **Require pull request reviews**: ✅ (2 reviewers)
- **Require status checks to pass before merging**: ✅
- **Required status checks**:
  - `build` (GitHub Actions)
  - `security` (GitHub Actions)
  - `release` (GitHub Actions)

## Branches de Hotfix

### Padrão de Nomenclatura
- `hotfix/correcao-critica`
- `hotfix/security-fix`

### Proteções
- **Proteção obrigatória**: ✅
- **Require pull request reviews**: ✅ (2 reviewers)
- **Require status checks to pass before merging**: ✅
- **Required status checks**:
  - `build` (GitHub Actions)
  - `security` (GitHub Actions)

## Como Configurar no GitHub

1. Acesse o repositório no GitHub
2. Vá para **Settings** > **Branches**
3. Clique em **Add rule**
4. Configure as regras conforme especificado acima
5. Salve as configurações

## Workflow de Desenvolvimento

### 1. Desenvolvimento de Nova Funcionalidade
```bash
# Criar branch a partir de develop
git checkout develop
git pull origin develop
git checkout -b feature/nova-funcionalidade

# Desenvolver e commitar
git add .
git commit -m "feat: adiciona nova funcionalidade"

# Push e criar PR para develop
git push origin feature/nova-funcionalidade
```

### 2. Release
```bash
# Criar branch de release a partir de develop
git checkout develop
git checkout -b release/v1.0.0

# Fazer ajustes finais e versionar
./scripts/version.sh patch "Release v1.0.0"

# Merge para main
git checkout main
git merge release/v1.0.0
git push origin main

# Merge de volta para develop
git checkout develop
git merge release/v1.0.0
git push origin develop
```

### 3. Hotfix
```bash
# Criar branch a partir de main
git checkout main
git checkout -b hotfix/correcao-critica

# Fazer correção e versionar
./scripts/version.sh patch "Hotfix: correção crítica"

# Merge para main
git checkout main
git merge hotfix/correcao-critica
git push origin main

# Merge para develop
git checkout develop
git merge hotfix/correcao-critica
git push origin develop
```

## Status Checks Necessários

### Build Pipeline
- Validação de configuração MkDocs
- Build da documentação
- Verificação de arquivos órfãos
- Geração de relatório de build

### Security Pipeline
- CodeQL analysis
- Dependency vulnerability scanning
- License compliance check

### Release Pipeline
- Geração de changelog
- Criação de release
- Atualização de documentação

## Administradores

Os seguintes usuários têm permissão para fazer push direto nas branches protegidas:
- Administradores do repositório
- Mantenedores do projeto

## Exceções

Em casos de emergência, os administradores podem:
1. Fazer push direto para branches protegidas
2. Fazer force push (com justificativa)
3. Deletar branches protegidas (apenas main/develop)

Todas as exceções devem ser documentadas e justificadas.
