# Guia de Versionamento

## 📋 Visão Geral

Este guia descreve como funciona o versionamento no projeto Gov Hub BR e como contribuidores podem criar novas versões seguindo as melhores práticas.

## 🏷️ Versionamento Semântico (SemVer)

O projeto adota o padrão [Semantic Versioning 2.0.0](https://semver.org/lang/pt-BR/).

### Formato: MAJOR.MINOR.PATCH

Dado um número de versão `MAJOR.MINOR.PATCH`, incremente:

- **MAJOR**: quando fizer mudanças incompatíveis na API
- **MINOR**: quando adicionar funcionalidades mantendo compatibilidade
- **PATCH**: quando corrigir bugs mantendo compatibilidade

### Exemplos Práticos

```
1.0.0 → 2.0.0  // Mudança incompatível (quebra APIs existentes)
1.0.0 → 1.1.0  // Nova funcionalidade (compatível)
1.0.0 → 1.0.1  // Correção de bug (compatível)
```

## 🚀 Criando uma Nova Versão

### Usando o Script de Versionamento

O projeto fornece um script automatizado para facilitar o processo:

```bash
# Sintaxe básica
./scripts/version.sh [tipo] "mensagem descritiva"
```

### Tipos de Incremento

#### PATCH - Correções de Bugs

```bash
./scripts/version.sh patch "Corrige erro de renderização no dashboard"
```

Use quando:
- Corrigir bugs
- Fazer pequenas melhorias
- Corrigir typos ou erros de documentação

#### MINOR - Novas Funcionalidades

```bash
./scripts/version.sh minor "Adiciona seção de visualização de gráficos"
```

Use quando:
- Adicionar novas funcionalidades
- Adicionar novas seções à documentação
- Melhorar funcionalidades existentes (sem quebrar compatibilidade)

#### MAJOR - Mudanças Incompatíveis

```bash
./scripts/version.sh major "Refatora estrutura completa da documentação"
```

Use quando:
- Fazer mudanças incompatíveis
- Remover funcionalidades
- Mudar APIs públicas

## 📝 Processo de Versionamento

### 1. Preparação

```bash
# Certifique-se de estar na branch correta
git checkout main  # ou develop, conforme o caso

# Atualize com o remoto
git pull origin main

# Verifique que não há mudanças pendentes
git status
```

### 2. Criação da Versão

```bash
# Execute o script
./scripts/version.sh patch "Descrição da mudança"
```

O script irá:
1. ✅ Validar o estado do repositório
2. ✅ Verificar a branch atual
3. ✅ Calcular a nova versão
4. ✅ Pedir confirmação
5. ✅ Criar a tag localmente
6. ✅ Fazer push da tag (se confirmado)

### 3. Automação Pós-Criação

Ao criar uma tag, automaticamente:
- 🔄 Workflow de release é acionado
- 📝 Changelog é gerado
- 🎉 Release é criada no GitHub
- 📦 Artefatos são publicados (se aplicável)

## 📚 Histórico de Versões

### Visualizando Tags

```bash
# Listar todas as tags
git tag

# Listar tags com anotações
git tag -l -n

# Visualizar detalhes de uma tag
git show v1.0.0
```

### Navegando entre Versões

```bash
# Fazer checkout de uma versão específica
git checkout v1.0.0

# Voltar para a última versão
git checkout main
```

## 🔄 Changelog Automático

### Como Funciona

O changelog é gerado automaticamente baseado nos commits:

```markdown
## [1.2.0] - 2024-10-21

### 🚀 Novas Funcionalidades
- feat: adiciona dashboard interativo
- feat: implementa busca avançada

### 🐛 Correções
- fix: corrige erro de autenticação
- fix: resolve problema de cache

### 📚 Documentação
- docs: atualiza guia de instalação
- docs: adiciona exemplos de uso
```

### Categorizações

- `feat:` → Novas Funcionalidades
- `fix:` → Correções
- `docs:` → Documentação
- `refactor:` → Refatorações
- `test:` → Testes
- `chore:` → Manutenção

## 🎯 Boas Práticas

### Para Mensagens de Versão

✅ **Bom:**
```bash
./scripts/version.sh minor "Adiciona sistema de notificações em tempo real"
```

❌ **Evite:**
```bash
./scripts/version.sh minor "update"
```

### Para Escolha do Tipo

| Situação | Tipo | Exemplo |
|----------|------|---------|
| Novo componente | `minor` | Adiciona nova página de dashboards |
| Correção de bug | `patch` | Corrige erro de validação |
| Mudança na API | `major` | Remove endpoint deprecated |
| Melhoria visual | `patch` | Ajusta espaçamento de elementos |
| Nova feature flag | `minor` | Adiciona toggle de modo escuro |

### Para Timing

- 🔄 **Releases frequentes** de patches (bugs críticos)
- 📅 **Releases mensais** de minor (novas funcionalidades)
- 🎯 **Releases planejadas** de major (mudanças significativas)

## 🔧 Comandos Avançados

### Criando Tags Manualmente

```bash
# Criar tag anotada
git tag -a v1.0.0 -m "Release 1.0.0 - Versão inicial"

# Push da tag
git push origin v1.0.0

# Push de todas as tags
git push origin --tags
```

### Removendo Tags

```bash
# Remover tag local
git tag -d v1.0.0

# Remover tag remota
git push origin --delete v1.0.0
```

### Tags Retroativas

Para criar tags em commits antigos:

```bash
# Encontre o hash do commit
git log --oneline

# Crie a tag no commit específico
git tag -a v0.1.0 abc1234 -m "Release inicial"

# Push da tag
git push origin v0.1.0
```

## 🔍 Troubleshooting

### Tag já existe

```bash
# Erro: tag 'v1.0.0' already exists

# Solução 1: Use uma versão diferente
./scripts/version.sh patch "Descrição"

# Solução 2: Remova a tag existente (cuidado!)
git tag -d v1.0.0
git push origin --delete v1.0.0
```

### Mudanças não commitadas

```bash
# Erro: You have unstaged changes

# Solução: Commit ou stash as mudanças
git add .
git commit -m "feat: mudanças necessárias"
# Agora tente criar a versão novamente
```

### Branch incorreta

```bash
# Erro: Not on main or develop branch

# Solução: Mude para a branch correta
git checkout main
./scripts/version.sh patch "Descrição"
```

## 📖 Recursos Adicionais

- [Semantic Versioning Spec](https://semver.org/lang/pt-BR/)
- [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/)
- [Conventional Commits](https://www.conventionalcommits.org/pt-br/)
- [Git Tagging](https://git-scm.com/book/en/v2/Git-Basics-Tagging)

## 🤝 Contribuindo

Sugestões para melhorar o processo de versionamento? Abra uma issue ou PR!

---

**Mantido por**: Comunidade Gov Hub BR
