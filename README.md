# Projeto de Automação BDD com Gherkin

## 📋 Descrição

Este projeto contém cenários de teste escritos em **Gherkin**, seguindo a metodologia **BDD (Behavior Driven Development)**.

O objetivo é documentar e validar os principais fluxos de uma aplicação de e-commerce, garantindo que os comportamentos esperados estejam descritos de forma clara e compreensível para equipes técnicas e de negócio.

---

## 📂 Estrutura do Projeto

```text
features/
│
├── login.feature
├── cadastro.feature
├── carrinho_compras.feature
└── compras.feature
```

### Arquivos de Funcionalidade

| Arquivo | Descrição |
|----------|------------|
| `login.feature` | Cenários relacionados à autenticação de usuários. |
| `cadastro.feature` | Cenários de criação e validação de cadastro de usuários. |
| `carrinho_compras.feature` | Cenários para inclusão, remoção e gerenciamento de produtos no carrinho. |
| `compras.feature` | Cenários relacionados ao processo de compra e finalização de pedidos. |

---

## 🧪 Funcionalidades Testadas

### Login
- Login com credenciais válidas
- Login com credenciais inválidas
- Validação de mensagens de erro
- Controle de acesso ao sistema

### Cadastro
- Cadastro de novo usuário
- Validação de campos obrigatórios
- Verificação de e-mail já cadastrado
- Regras de negócio para criação de conta

### Carrinho de Compras
- Adicionar produtos ao carrinho
- Remover produtos
- Atualizar quantidades
- Visualizar itens selecionados

### Compras
- Finalizar pedido
- Escolher forma de pagamento
- Confirmar compra
- Validar geração do pedido

---

## 📝 Exemplo de Cenário Gherkin

```gherkin
Funcionalidade: Login

Cenário: Realizar login com sucesso
  Dado que o usuário esteja na página de login
  Quando informar usuário e senha válidos
  E clicar no botão "Entrar"
  Então deverá acessar a área logada do sistema
```

---

## 🚀 Boas Práticas Utilizadas

- Escrita dos cenários em linguagem de negócio.
- Uso de Given / When / Then (Dado / Quando / Então).
- Cenários independentes.
- Reutilização de passos quando possível.
- Organização por funcionalidades.

---

## 👥 Público-Alvo

Este projeto pode ser utilizado por:

- Analistas de Teste
- QA Engineers
- Desenvolvedores
- Product Owners
- Analistas de Negócio

---

## 📌 Tecnologias

- Gherkin
- BDD (Behavior Driven Development)
- Cucumber (quando integrado à automação)

---

## Autor

Desenvolvido para documentação e validação de requisitos através de cenários BDD.
