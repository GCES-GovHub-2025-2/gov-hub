#!/bin/bash

# Script para criação de tags retroativas baseadas no histórico de commits
# Uso: ./scripts/create-retroactive-tags.sh [--dry-run]

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Verificar se é dry-run
DRY_RUN=false
if [[ "$1" == "--dry-run" ]]; then
    DRY_RUN=true
    echo -e "${YELLOW}🧪 Modo DRY-RUN ativado - nenhuma tag será criada${NC}"
fi

echo -e "${BLUE}🏷️ Gov Hub BR - Criação de Tags Retroativas${NC}"
echo ""

# Função para analisar commits importantes
analyze_commits() {
    echo -e "${BLUE}🔍 Analisando histórico de commits...${NC}"
    
    # Buscar commits importantes
    local important_commits=$(git log --oneline --grep="feat\|fix\|docs\|merge" --all | head -20)
    
    echo -e "${GREEN}📋 Commits importantes encontrados:${NC}"
    echo "$important_commits"
    echo ""
}

# Função para sugerir tags baseadas no histórico
suggest_tags() {
    echo -e "${BLUE}💡 Sugestões de tags retroativas:${NC}"
    echo ""
    
    # Analisar commits para identificar marcos
    local commits=$(git log --oneline --all)
    
    # Identificar commits específicos
    local initial_commit=$(echo "$commits" | tail -1 | cut -d' ' -f1)
    local interactive_commit=$(echo "$commits" | grep -i "interativo\|interactive\|video" | head -1 | cut -d' ' -f1 || echo "")
    local config_commit=$(echo "$commits" | grep -i "configuração\|ambiente\|environment" | head -1 | cut -d' ' -f1 || echo "")
    local current_commit=$(git rev-parse HEAD)
    
    echo -e "${GREEN}v0.1.0 - Versão Inicial${NC}"
    echo "  Commit: $initial_commit"
    echo "  Descrição: Release inicial da documentação do Gov Hub BR"
    echo ""
    
    if [[ -n "$interactive_commit" ]]; then
        echo -e "${GREEN}v0.2.0 - Seções Interativas${NC}"
        echo "  Commit: $interactive_commit"
        echo "  Descrição: Adição de seções interativas e vídeos"
        echo ""
    fi
    
    if [[ -n "$config_commit" ]]; then
        echo -e "${GREEN}v0.3.0 - Configuração de Ambiente${NC}"
        echo "  Commit: $config_commit"
        echo "  Descrição: Configuração de ambiente e melhorias na estrutura"
        echo ""
    fi
    
    echo -e "${GREEN}v1.0.0 - Gerência de Configuração${NC}"
    echo "  Commit: $current_commit"
    echo "  Descrição: Implementação completa de gerência de configuração"
    echo ""
}

# Função para criar tags
create_tags() {
    echo -e "${BLUE}🏷️ Criando tags retroativas...${NC}"
    
    # Obter commits importantes
    local commits=$(git log --oneline --all)
    local initial_commit=$(echo "$commits" | tail -1 | cut -d' ' -f1)
    local interactive_commit=$(echo "$commits" | grep -i "interativo\|interactive\|video" | head -1 | cut -d' ' -f1 || echo "")
    local config_commit=$(echo "$commits" | grep -i "configuração\|ambiente\|environment" | head -1 | cut -d' ' -f1 || echo "")
    local current_commit=$(git rev-parse HEAD)
    
    # Criar tag v0.1.0
    if [[ "$DRY_RUN" == "true" ]]; then
        echo -e "${YELLOW}[DRY-RUN] git tag -a v0.1.0 $initial_commit -m \"Release inicial da documentação do Gov Hub BR\"${NC}"
    else
        git tag -a v0.1.0 "$initial_commit" -m "Release inicial da documentação do Gov Hub BR"
        echo -e "${GREEN}✅ Tag v0.1.0 criada${NC}"
    fi
    
    # Criar tag v0.2.0 se commit interativo existir
    if [[ -n "$interactive_commit" ]]; then
        if [[ "$DRY_RUN" == "true" ]]; then
            echo -e "${YELLOW}[DRY-RUN] git tag -a v0.2.0 $interactive_commit -m \"Adição de seções interativas e vídeos\"${NC}"
        else
            git tag -a v0.2.0 "$interactive_commit" -m "Adição de seções interativas e vídeos"
            echo -e "${GREEN}✅ Tag v0.2.0 criada${NC}"
        fi
    fi
    
    # Criar tag v0.3.0 se commit de configuração existir
    if [[ -n "$config_commit" ]]; then
        if [[ "$DRY_RUN" == "true" ]]; then
            echo -e "${YELLOW}[DRY-RUN] git tag -a v0.3.0 $config_commit -m \"Configuração de ambiente e melhorias\"${NC}"
        else
            git tag -a v0.3.0 "$config_commit" -m "Configuração de ambiente e melhorias"
            echo -e "${GREEN}✅ Tag v0.3.0 criada${NC}"
        fi
    fi
    
    # Criar tag v1.0.0 (atual)
    if [[ "$DRY_RUN" == "true" ]]; then
        echo -e "${YELLOW}[DRY-RUN] git tag -a v1.0.0 $current_commit -m \"Implementação completa de gerência de configuração\"${NC}"
    else
        git tag -a v1.0.0 "$current_commit" -m "Implementação completa de gerência de configuração"
        echo -e "${GREEN}✅ Tag v1.0.0 criada${NC}"
    fi
}

# Função para mostrar tags criadas
show_tags() {
    echo -e "${BLUE}📋 Tags criadas:${NC}"
    git tag -l | sort -V
    echo ""
}

# Função para gerar changelog
generate_changelog() {
    echo -e "${BLUE}📝 Gerando changelog...${NC}"
    
    if [[ "$DRY_RUN" == "true" ]]; then
        echo -e "${YELLOW}[DRY-RUN] Changelog seria gerado automaticamente${NC}"
    else
        # Criar arquivo de changelog
        cat > CHANGELOG.md << 'EOF'
# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [1.0.0] - $(date +%Y-%m-%d)

### Adicionado
- Implementação completa de gerência de configuração
- Estratégia de branches (git-flow)
- Versionamento semântico (SemVer)
- Dependabot para atualizações automáticas
- Validação de segurança com CodeQL
- Workflows de CI/CD melhorados
- Scripts de automação
- Documentação completa

### Mudado
- README atualizado com informações de versionamento
- Workflows atualizados para suportar múltiplas branches

## [0.3.0] - $(date +%Y-%m-%d)

### Adicionado
- Configuração de ambiente
- Melhorias na estrutura de documentação

## [0.2.0] - $(date +%Y-%m-%d)

### Adicionado
- Seções interativas
- Vídeos explicativos
- Melhorias na interface

## [0.1.0] - $(date +%Y-%m-%d)

### Adicionado
- Release inicial da documentação
- Estrutura básica do projeto
- Conteúdo inicial sobre o Gov Hub BR

EOF
        echo -e "${GREEN}✅ Changelog gerado${NC}"
    fi
}

# Função principal
main() {
    # Verificar se estamos em um repositório git
    if ! git rev-parse --git-dir > /dev/null 2>&1; then
        echo -e "${RED}Erro: Não estamos em um repositório git${NC}"
        exit 1
    fi
    
    # Analisar commits
    analyze_commits
    
    # Sugerir tags
    suggest_tags
    
    # Confirmar ação
    if [[ "$DRY_RUN" == "false" ]]; then
        echo -e "${YELLOW}⚠️ Esta operação criará tags retroativas no repositório.${NC}"
        read -p "Continuar? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${YELLOW}Operação cancelada.${NC}"
            exit 1
        fi
    fi
    
    # Criar tags
    create_tags
    
    # Mostrar tags
    if [[ "$DRY_RUN" == "false" ]]; then
        show_tags
        generate_changelog
        
        echo -e "${GREEN}🎉 Tags retroativas criadas com sucesso!${NC}"
        echo -e "${YELLOW}💡 Próximos passos:${NC}"
        echo -e "${YELLOW}1. Push das tags: git push origin --tags${NC}"
        echo -e "${YELLOW}2. Criar releases no GitHub${NC}"
        echo -e "${YELLOW}3. Verificar workflows de release${NC}"
    else
        echo -e "${GREEN}🧪 Dry-run concluído - nenhuma alteração foi feita${NC}"
    fi
}

# Executar função principal
main "$@"
