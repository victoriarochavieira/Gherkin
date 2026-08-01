# language: pt
Funcionalidade: Cupom de desconto
  Como um cliente finalizando uma compra
  Eu quero aplicar um cupom de desconto
  Para que eu possa pagar um valor menor pelo meu pedido

  Contexto:
    Dado que estou na página do carrinho de compras
    E possuo itens adicionados ao carrinho

  Cenário: Aplicação de cupom válido
    Dado que informo o código de cupom "DESCONTO10" válido e ativo
    Quando clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Cupom aplicado com sucesso"
    E o valor total do pedido deve ser atualizado com o desconto correspondente

  Cenário: Tentativa de aplicar cupom inexistente
    Dado que informo o código de cupom "NAOEXISTE123"
    Quando clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Cupom inválido ou não encontrado"
    E o valor total do pedido não deve ser alterado

  Cenário: Tentativa de aplicar cupom expirado
    Dado que informo um código de cupom que já passou da data de validade
    Quando clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Este cupom expirou"
    E o valor total do pedido não deve ser alterado

  Cenário: Tentativa de aplicar cupom já utilizado pelo usuário
    Dado que já utilizei este cupom em uma compra anterior
    E o cupom é de uso único por cliente
    Quando informo o mesmo código de cupom
    E clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Você já utilizou este cupom"

  Cenário: Cupom com valor mínimo de compra não atingido
    Dado que o cupom "DESCONTO10" exige valor mínimo de compra de R$ 100,00
    E o valor atual do carrinho é R$ 60,00
    Quando informo o código do cupom
    E clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Valor mínimo de R$ 100,00 não atingido para este cupom"
    E o desconto não deve ser aplicado

  Cenário: Cupom válido após atingir o valor mínimo de compra
    Dado que o cupom "DESCONTO10" exige valor mínimo de compra de R$ 100,00
    E adiciono itens ao carrinho até atingir R$ 120,00
    Quando informo o código do cupom
    E clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Cupom aplicado com sucesso"
    E o desconto deve ser calculado sobre o valor total do carrinho

  Cenário: Remoção de cupom já aplicado
    Dado que já apliquei um cupom válido ao meu pedido
    Quando clico no botão "Remover cupom"
    Então o desconto deve ser removido
    E o valor total do pedido deve voltar ao valor original

  Cenário: Tentativa de aplicar dois cupons ao mesmo pedido
    Dado que já apliquei um cupom válido ao meu pedido
    Quando tento aplicar um segundo cupom
    Então devo ver a mensagem "Só é permitido um cupom por pedido"
    E apenas o primeiro cupom deve permanecer aplicado

  Cenário: Campo de cupom vazio
    Dado que deixo o campo de código do cupom em branco
    Quando clico no botão "Aplicar cupom"
    Então devo ver a mensagem "Informe um código de cupom"

  Esquema do Cenário: Validação de diferentes tipos de cupom
    Dado que informo o código de cupom "<codigo>"
    Quando clico no botão "Aplicar cupom"
    Então devo ver a mensagem "<mensagem>"

    Exemplos:
      | codigo         | mensagem                              |
      | FRETEGRATIS    | Frete grátis aplicado ao pedido       |
      | DESCONTO20     | Cupom aplicado com sucesso            |
      | BLACKFRIDAY50  | Cupom aplicado com sucesso            |
      | ¬¬¬INVALIDO¬¬¬ | Cupom inválido ou não encontrado      |

  Cenário: Cupom deixa de ser válido durante o checkout
    Dado que apliquei um cupom válido ao meu pedido
    E o cupom expira enquanto eu ainda estou finalizando a compra
    Quando avanço para a etapa de pagamento
    Então devo ver a mensagem "O cupom aplicado expirou e foi removido do seu pedido"
    E o valor total deve ser recalculado sem o desconto
