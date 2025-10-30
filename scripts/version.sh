#!/bin/bash

# Script para versionamento semântico do Gov Hub BR
# Uso: ./scripts/version.sh [major|minor|patch] [mensagem]

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para exibir ajuda
show_help() {
    echo -e "${BLUE}Gov Hub BR - Versionamento Semântico${NC}"
    echo ""
    echo "Uso: $0 [major|minor|patch] [mensagem]"
    echo ""
    echo "Tipos de versão:"
    echo "  major  - Incrementa a versão principal (1.0.0 -> 2.0.0)"
    echo "  minor  - Incrementa a versão menor (1.0.0 -> 1.1.0)"
    echo "  patch  - Incrementa a versão de patch (1.0.0 -> 1.0.1)"
    echo ""
    echo "Exemplos:"
    echo "  $0 patch \"Correção de bugs na documentação\""
    echo "  $0 minor \"Adição de nova seção de tutoriais\""
    echo "  $0 major \"Refatoração completa da documentação\""
    echo ""
}

# Função para obter a versão atual
get_current_version() {
    local latest_tag=$(git describe --tags --abbrev=0 2>/dev/null || echo "v0.0.0")
    echo "${latest_tag#v}"
}

# Função para incrementar versão
increment_version() {
    local current_version=$1
    local increment_type=$2
    
    IFS='.' read -ra VERSION_PARTS <<< "$current_version"
    local major=${VERSION_PARTS[0]}
    local minor=${VERSION_PARTS[1]}
    local patch=${VERSION_PARTS[2]}
    
    case $increment_type in
        major)
            major=$((major + 1))
            minor=0
            patch=0
            ;;
        minor)
            minor=$((minor + 1))
            patch=0
            ;;
        patch)
            patch=$((patch + 1))
            ;;
        *)
            echo -e "${RED}Erro: Tipo de incremento inválido. Use major, minor ou patch.${NC}"
            exit 1
            ;;
    esac
    
    echo "$major.$minor.$patch"
}

# Função para validar se estamos na branch correta
validate_branch() {
    local current_branch=$(git branch --show-current)
    
    if [[ "$current_branch" != "main" && "$current_branch" != "develop" ]]; then
        echo -e "${YELLOW}Aviso: Você está na branch '$current_branch'.${NC}"
        echo -e "${YELLOW}Recomendado fazer release a partir de 'main' ou 'develop'.${NC}"
        read -p "Continuar mesmo assim? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 1
        fi
    fi
}

# Função para verificar se há mudanças não commitadas
check_working_directory() {
    if ! git diff-index --quiet HEAD --; then
        echo -e "${RED}Erro: Há mudanças não commitadas no diretório de trabalho.${NC}"
        echo -e "${RED}Faça commit das mudanças antes de criar uma nova versão.${NC}"
        exit 1
    fi
}

# Função principal
main() {
    # Verificar argumentos
    if [[ $# -eq 0 ]]; then
        show_help
        exit 1
    fi
    
    local increment_type=$1
    local release_message=${2:-"Release $increment_type"}
    
    # Validar tipo de incremento
    if [[ "$increment_type" != "major" && "$increment_type" != "minor" && "$increment_type" != "patch" ]]; then
        echo -e "${RED}Erro: Tipo de incremento inválido: '$increment_type'${NC}"
        show_help
        exit 1
    fi
    
    echo -e "${BLUE}🚀 Iniciando processo de versionamento...${NC}"
    
    # Validar branch
    validate_branch
    
    # Verificar diretório de trabalho
    check_working_directory
    
    # Obter versão atual
    local current_version=$(get_current_version)
    local new_version=$(increment_version "$current_version" "$increment_type")
    
    echo -e "${GREEN}Versão atual: v$current_version${NC}"
    echo -e "${GREEN}Nova versão: v$new_version${NC}"
    echo -e "${GREEN}Mensagem: $release_message${NC}"
    echo ""
    
    # Confirmar ação
    read -p "Continuar com a criação da versão? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}Operação cancelada.${NC}"
        exit 1
    fi
    
    # Criar tag
    echo -e "${BLUE}Criando tag v$new_version...${NC}"
    git tag -a "v$new_version" -m "$release_message"
    
    # Push da tag
    echo -e "${BLUE}Enviando tag para o repositório remoto...${NC}"
    git push origin "v$new_version"
    
    echo -e "${GREEN}✅ Versão v$new_version criada com sucesso!${NC}"
    echo -e "${GREEN}🔗 A release será criada automaticamente via GitHub Actions.${NC}"
    echo -e "${GREEN}📝 Changelog será gerado automaticamente.${NC}"
    
    # Sugestões
    echo ""
    echo -e "${YELLOW}💡 Próximos passos:${NC}"
    echo -e "${YELLOW}1. Verifique a release em: https://github.com/GCES-GovHub-2025-2/gov-hub/releases${NC}"
    echo -e "${YELLOW}2. O changelog será atualizado automaticamente${NC}"
    echo -e "${YELLOW}3. A documentação será atualizada no GitHub Pages${NC}"
}

# Executar função principal
main "$@"
