# Padrões de Código e Estilo

## 📋 Visão Geral

Este documento define os padrões de código, estilo e boas práticas a serem seguidos no projeto Gov Hub BR para garantir consistência e qualidade.

## 🐍 Python

### Estilo de Código

Seguimos a [PEP 8](https://peps.python.org/pep-0008/) com algumas adaptações:

```python
# ✅ Bom
def calcular_total_impostos(valor_bruto: float, aliquota: float) -> float:
    """
    Calcula o total de impostos sobre um valor.
    
    Args:
        valor_bruto: Valor base para cálculo
        aliquota: Alíquota em percentual (ex: 15 para 15%)
    
    Returns:
        float: Valor total de impostos
    """
    return valor_bruto * (aliquota / 100)


# ❌ Evite
def calc(v,a):
    return v*(a/100)
```

### Convenções de Nomenclatura

| Tipo | Convenção | Exemplo |
|------|-----------|---------|
| Variáveis | snake_case | `total_registros` |
| Funções | snake_case | `processar_dados()` |
| Classes | PascalCase | `ProcessadorDados` |
| Constantes | UPPER_SNAKE_CASE | `MAX_TENTATIVAS` |
| Privado | _prefixo | `_metodo_interno()` |

### Docstrings

Use Google Style docstrings:

```python
def processar_lote(dados: list, tamanho_lote: int = 100) -> dict:
    """
    Processa dados em lotes para otimizar performance.
    
    Args:
        dados: Lista de registros a processar
        tamanho_lote: Número de registros por lote (padrão: 100)
    
    Returns:
        dict: Estatísticas do processamento com chaves:
            - total: Total de registros processados
            - sucesso: Número de sucessos
            - erros: Número de erros
    
    Raises:
        ValueError: Se tamanho_lote for menor que 1
    
    Example:
        >>> dados = [1, 2, 3, 4, 5]
        >>> resultado = processar_lote(dados, tamanho_lote=2)
        >>> print(resultado['total'])
        5
    """
    pass
```

### Type Hints

Sempre use type hints:

```python
from typing import List, Dict, Optional, Union

def buscar_usuario(user_id: int) -> Optional[Dict[str, str]]:
    """Busca usuário por ID."""
    pass

def processar_usuarios(usuarios: List[Dict]) -> List[str]:
    """Processa lista de usuários."""
    pass
```

### Imports

Ordem dos imports:

```python
# 1. Biblioteca padrão
import os
import sys
from datetime import datetime

# 2. Bibliotecas de terceiros
import pandas as pd
import requests
from sqlalchemy import create_engine

# 3. Imports locais
from app.models import Usuario
from app.utils import validar_cpf
```

## 📝 Markdown

### Estrutura de Documentos

```markdown
# Título Principal (H1) - Apenas Um

Parágrafo introdutório explicando o documento.

## Seção Principal (H2)

Conteúdo da seção.

### Subseção (H3)

Detalhes específicos.

#### Sub-subseção (H4)

Raramente necessário, use com moderação.
```

### Código em Markdown

Use blocos de código com linguagem especificada:

````markdown
```python
def exemplo():
    return "código"
```

```bash
git commit -m "mensagem"
```
````

### Listas

```markdown
<!-- Lista não ordenada -->
- Item 1
- Item 2
  - Subitem 2.1
  - Subitem 2.2

<!-- Lista ordenada -->
1. Primeiro passo
2. Segundo passo
3. Terceiro passo

<!-- Checklist -->
- [ ] Tarefa pendente
- [x] Tarefa concluída
```

### Links e Referências

```markdown
<!-- Link inline -->
Veja o [guia de contribuição](CONTRIBUTING.md).

<!-- Link com referência -->
Consulte a [documentação oficial][docs].

[docs]: https://docs.example.com
```

## 🎨 YAML

### GitHub Actions

```yaml
name: Nome Descritivo do Workflow

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

permissions:
  contents: read
  
jobs:
  build:
    runs-on: ubuntu-latest
    
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.11'
      
      - name: Install dependencies
        run: |
          pip install -r requirements.txt
```

### Convenções YAML

- Use 2 espaços para indentação
- Aspas duplas para strings com espaços
- Sem aspas para strings simples
- Comente seções complexas

## 🔧 Shell Scripts

### Estrutura Básica

```bash
#!/bin/bash

# Script: nome-do-script.sh
# Descrição: O que o script faz
# Autor: Nome do Autor
# Data: YYYY-MM-DD

set -e  # Sair em caso de erro
set -u  # Erro em variáveis não definidas

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'  # No Color

# Função principal
main() {
    echo -e "${GREEN}Iniciando...${NC}"
    # Lógica aqui
}

# Executar
main "$@"
```

### Boas Práticas

```bash
# ✅ Bom: Use variáveis descritivas
readonly DATABASE_URL="postgresql://localhost/db"
readonly MAX_RETRIES=3

# ✅ Bom: Valide argumentos
if [[ $# -lt 1 ]]; then
    echo "Uso: $0 <arquivo>"
    exit 1
fi

# ✅ Bom: Aspas em variáveis
cp "$source_file" "$destination_dir/"

# ❌ Evite: Sem aspas
cp $source_file $destination_dir/
```

## 📋 Commits

### Conventional Commits

Formato: `<tipo>(<escopo>): <descrição>`

**Tipos:**
- `feat`: Nova funcionalidade
- `fix`: Correção de bug
- `docs`: Documentação
- `style`: Formatação
- `refactor`: Refatoração
- `test`: Testes
- `chore`: Manutenção

**Exemplos:**

```bash
# ✅ Bom
feat(dashboard): adiciona gráfico de pizza para visualização
fix(api): corrige erro de timeout em requests grandes
docs(readme): atualiza instruções de instalação

# ❌ Evite
update files
fix bug
changes
```

### Mensagens de Commit

```bash
# ✅ Bom: Imperativo, claro e conciso
feat: adiciona validação de CPF

Implementa validação de CPF usando algoritmo
de dígitos verificadores conforme norma.

Closes #123

# ❌ Evite: Passado, vago
added some stuff
fix
changes in files
```

## 🎨 Formatação e Linting

### Python

```bash
# Instalar ferramentas
pip install black isort flake8 mypy

# Formatação automática
black .
isort .

# Verificação
flake8 .
mypy .
```

### Configuração (pyproject.toml)

```toml
[tool.black]
line-length = 88
target-version = ['py311']

[tool.isort]
profile = "black"
line_length = 88

[tool.flake8]
max-line-length = 88
extend-ignore = E203, W503
```

## 📐 Estrutura de Arquivos

### Organização de Projeto

```
projeto/
├── docs/                  # Documentação
│   ├── contributing/     # Guias de contribuição
│   └── arquitetura/      # Documentação técnica
├── src/                  # Código fonte
│   ├── __init__.py
│   ├── models/          # Modelos de dados
│   ├── services/        # Lógica de negócio
│   └── utils/           # Utilidades
├── tests/               # Testes
│   ├── unit/
│   └── integration/
├── scripts/             # Scripts auxiliares
├── .github/             # Workflows e templates
├── .gitignore
├── README.md
└── requirements.txt
```

### Nomenclatura de Arquivos

| Tipo | Padrão | Exemplo |
|------|--------|---------|
| Python | snake_case.py | `processar_dados.py` |
| Markdown | kebab-case.md | `guia-contribuicao.md` |
| Config | kebab-case | `.pre-commit-config.yaml` |
| Scripts | kebab-case.sh | `deploy-prod.sh` |

## ✅ Checklist de Qualidade

Antes de fazer commit:

- [ ] Código formatado (black, prettier)
- [ ] Imports organizados (isort)
- [ ] Sem erros de linting
- [ ] Type hints adicionados (Python)
- [ ] Docstrings atualizadas
- [ ] Testes passando
- [ ] Documentação atualizada
- [ ] Commit message segue padrão

## 🔍 Code Review

### O que revisar

1. **Funcionalidade**: Faz o que deveria?
2. **Legibilidade**: Fácil de entender?
3. **Manutenibilidade**: Fácil de modificar?
4. **Performance**: Eficiente?
5. **Segurança**: Sem vulnerabilidades?
6. **Testes**: Bem testado?

### Feedback Construtivo

```markdown
<!-- ✅ Bom -->
Sugestão: Podemos usar list comprehension aqui para melhorar a legibilidade:
`resultado = [x * 2 for x in numeros]`

<!-- ❌ Evite -->
Este código está ruim. Refaça.
```

## 📚 Recursos

- [PEP 8 - Style Guide](https://peps.python.org/pep-0008/)
- [Google Python Style Guide](https://google.github.io/styleguide/pyguide.html)
- [Conventional Commits](https://www.conventionalcommits.org/pt-br/)
- [Keep a Changelog](https://keepachangelog.com/pt-BR/)

---

**Mantido por**: Comunidade Gov Hub BR
