# Guia de Contribuição - Gov Hub BR

Obrigado por considerar contribuir com o **Gov Hub BR**! Acreditamos que a colaboração é essencial para construir soluções públicas mais eficientes, transparentes e sustentáveis.

O Gov Hub BR é um projeto open-source com o propósito de transformar dados públicos em ativos estratégicos para a administração pública e a sociedade. Toda contribuição, seja código, documentação, ideias ou feedback, é bem-vinda.

## 📋 Índice

- [Como Contribuir](#como-contribuir)
- [Padrões e Boas Práticas](#padrões-e-boas-práticas)
- [Processo de Review](#processo-de-review)
- [Comunidade](#comunidade)

## 🚀 Como Contribuir

### 1. Fork e Clone do Repositório

```bash
# Fork pelo GitHub, depois clone seu fork
git clone git@github.com:seu-usuario/gov-hub.git
cd gov-hub

# Adicione o repositório original como upstream
git remote add upstream git@github.com:GovHub-br/gov-hub.git
```

### 2. Configure o Ambiente

```bash
# Instale as dependências
npm install
pip install -r requirements.txt

# Configure o ambiente de desenvolvimento
docker-compose up -d
```

### 3. Crie uma Branch

Siga nossa convenção de nomenclatura:

```bash
# Para novas funcionalidades
git checkout -b feature/descricao-da-funcionalidade

# Para correções de bugs
git checkout -b fix/descricao-do-bug

# Para melhorias na documentação
git checkout -b docs/descricao-da-melhoria
```

### 4. Faça suas Alterações

Tipos de contribuições que aceitamos:

- ✅ Melhorias no código ou pipelines de dados
- ✅ Ajustes ou acréscimos na documentação
- ✅ Sugestões de novas funcionalidades
- ✅ Correção de erros ou inconsistências
- ✅ Testes automatizados
- ✅ Melhorias de performance

### 5. Commit suas Mudanças

Seguimos o padrão [Conventional Commits](https://www.conventionalcommits.org/pt-br/):

```bash
# Formato
git commit -m "tipo(escopo): descrição"

# Exemplos
git commit -m "feat: adiciona dashboard de métricas"
git commit -m "fix: corrige erro de renderização no mobile"
git commit -m "docs: atualiza guia de instalação"
```

**Tipos de commit:**
- `feat`: Nova funcionalidade
- `fix`: Correção de bug
- `docs`: Alterações na documentação
- `style`: Formatação, espaçamento
- `refactor`: Refatoração de código
- `test`: Adição ou correção de testes
- `chore`: Tarefas de manutenção

### 6. Envie seu Pull Request

```bash
# Push da sua branch
git push origin feature/sua-funcionalidade

# Crie o PR no GitHub para a branch 'develop'
```

#### Checklist do Pull Request

- [ ] Código segue os padrões do projeto
- [ ] Testes foram adicionados/atualizados
- [ ] Documentação foi atualizada
- [ ] Commits seguem o padrão Conventional Commits
- [ ] Branch está atualizada com `develop`
- [ ] CI/CD está passando

## 📝 Padrões e Boas Práticas

### Código

- Use nomes descritivos para variáveis e funções
- Comente código complexo
- Mantenha funções pequenas e focadas
- Siga o princípio DRY (Don't Repeat Yourself)

### Documentação

- Escreva em português brasileiro
- Use linguagem clara e objetiva
- Inclua exemplos quando apropriado
- Mantenha a documentação atualizada com o código

### Commits

- Um commit por mudança lógica
- Mensagens claras e descritivas
- Referencia issues relacionadas (`#123`)
- Evite commits muito grandes

### Pull Requests

- **Título**: Use o padrão de commits (`feat:`, `fix:`, etc.)
- **Descrição**: Explique o que foi feito e por quê
- **Issues**: Referencie issues relacionadas
- **Screenshots**: Inclua para mudanças visuais
- **Testes**: Descreva como testar suas mudanças

## 🔍 Processo de Review

### O que esperamos

1. **Respeito**: Mantenha discussões construtivas e respeitosas
2. **Paciência**: Reviews podem levar algum tempo
3. **Abertura**: Esteja aberto a sugestões e feedbacks

### O que revisamos

- ✅ Funcionalidade: O código faz o que deveria?
- ✅ Qualidade: O código está bem escrito?
- ✅ Testes: Há testes adequados?
- ✅ Documentação: Está bem documentado?
- ✅ Compatibilidade: Não quebra funcionalidades existentes?

### Processo

1. **Submissão**: Você cria o PR
2. **Revisão Automática**: CI/CD executa testes
3. **Revisão Manual**: Mantenedores revisam o código
4. **Feedback**: Sugestões de melhorias (se necessário)
5. **Aprovação**: PR é aprovado
6. **Merge**: Incorporado ao projeto

## 🏗️ Estrutura do Projeto

### Repositórios

- **[gov-hub](https://github.com/GovHub-br/gov-hub)** - Documentação
- **[data-application-gov-hub](https://github.com/GovHub-br/data-application-gov-hub)** - Processamento de dados
- Outros repositórios conforme necessário

### Branches

- `main` - Código em produção
- `develop` - Desenvolvimento ativo
- `feature/*` - Novas funcionalidades
- `fix/*` - Correções de bugs
- `hotfix/*` - Correções urgentes

Para mais detalhes, consulte [Guia de Gerência de Configuração](docs/contributing/gerencia-configuracao.md).

## 📚 Recursos Úteis

### Documentação

- [Gerência de Configuração](docs/contributing/gerencia-configuracao.md)
- [Arquitetura de Repositórios](ARQUITETURA_REPOSITORIOS.md)
- [README Principal](README.md)

### Ferramentas

- [Git Flow](https://nvie.com/posts/a-successful-git-branching-model/)
- [Conventional Commits](https://www.conventionalcommits.org/pt-br/)
- [Semantic Versioning](https://semver.org/lang/pt-BR/)

## 🤝 Comunidade

### Comunicação

- **Issues**: Para bugs e sugestões
- **Pull Requests**: Para contribuições de código
- **Discussions**: Para discussões gerais
- **Email**: lablivreunb@gmail.com

### Código de Conduta

Leia nosso [Código de Conduta](CODE_OF_CONDUCT.md) para entender o comportamento esperado na comunidade.

### Reconhecimento

Todas as contribuições são reconhecidas e valorizadas. Contribuidores significativos serão adicionados aos créditos do projeto.

## 🎯 Primeiros Passos

Novo no projeto? Comece por aqui:

1. Leia o [README](README.md) para entender o projeto
2. Configure o [ambiente de desenvolvimento](#2-configure-o-ambiente)
3. Explore issues com a label `good first issue`
4. Faça sua primeira contribuição!

## 💡 Dúvidas?

- Abra uma issue com a label `question`
- Entre em contato: lablivreunb@gmail.com
- Consulte a documentação existente

---

**Obrigado por contribuir com o Gov Hub BR!** 🚀

Juntos, transformamos dados públicos em valor para a sociedade.