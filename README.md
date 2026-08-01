# Projeto de Automação BDD com Gherkin

## 📋 Descrição
Este projeto contém cenários de teste escritos em **Gherkin**, seguindo a metodologia **BDD (Behavior Driven Development)**.
O objetivo é documentar e validar os principais fluxos de uma aplicação de e-commerce, garantindo que os comportamentos esperados estejam descritos de forma clara e compreensível para equipes técnicas e de negócio.

---

## 📂 Estrutura do Projeto
```text
features/
│
├── busca_produtos.feature
├── login.feature
├── cadastro.feature
├── carrinho_compras.feature
├── compras.feature
├── pagamento.feature
├── cupom_desconto.feature
├── cancelamento_pedido.feature
├── rastreamento_pedido.feature
└── recuperacao_senha.feature
```

### Arquivos de Funcionalidade
| Arquivo | Descrição |
|----------|------------|
| `busca_produtos.feature` | Cenários de busca e filtragem de produtos no catálogo. |
| `login.feature` | Cenários relacionados à autenticação de usuários. |
| `cadastro.feature` | Cenários de criação e validação de cadastro de usuários. |
| `carrinho_compras.feature` | Cenários para inclusão, remoção e gerenciamento de produtos no carrinho. |
| `compras.feature` | Cenários relacionados ao processo de compra e finalização de pedidos. |
| `pagamento.feature` | Cenários de pagamento no checkout, incluindo diferentes formas e falhas de pagamento. |
| `cupom_desconto.feature` | Cenários de aplicação, remoção e validação de cupons de desconto. |
| `cancelamento_pedido.feature` | Cenários de cancelamento de pedido conforme o status e forma de pagamento. |
| `rastreamento_pedido.feature` | Cenários de acompanhamento do status e localização do pedido. |
| `recuperacao_senha.feature` | Cenários de solicitação e redefinição de senha esquecida. |

---

## 🧪 Funcionalidades Testadas

### Busca de Produtos
- Busca por nome, categoria e filtros
- Busca sem resultados
- Ordenação e paginação de resultados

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

### Pagamento
- Pagamento aprovado e recusado
- Diferentes formas de pagamento (cartão, boleto, pix)
- Validação de dados de cartão

### Cupom de Desconto
- Aplicação de cupom válido, expirado e inexistente
- Regras de valor mínimo de compra
- Remoção e limite de um cupom por pedido

### Cancelamento de Pedido
- Cancelamento conforme status do pedido (processamento, enviado, entregue)
- Reembolso conforme forma de pagamento
- Cancelamento parcial de itens

### Rastreamento de Pedido
- Consulta de status por etapa (processamento, enviado, em trânsito, entregue)
- Pedido atrasado ou extraviado
- Atualização automática do status

### Recuperação de Senha
- Solicitação com e-mail cadastrado e não cadastrado
- Redefinição com link válido, expirado ou já utilizado
- Validação de critérios de segurança da nova senha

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
