Feature: Finalização de compra
  Como um usuário com itens no carrinho
  Quero concluir meu pedido com pagamento
  Para receber os produtos comprados

  Background:
    Given que estou logado e tenho itens no carrinho
    And que estou na página de checkout

  Scenario: Pagamento com cartão de crédito aprovado
    When seleciono a forma de pagamento "Cartão de crédito"
    And preencho os dados do cartão com:
      | Número   | 4111 1111 1111 1111 |
      | Validade | 12/2028              |
      | CVV      | 123                  |
      | Nome     | MARIA SILVA          |
    And seleciono "3x sem juros"
    And clico em "Finalizar pedido"
    Then o pedido deve ser criado com status "Aprovado"
    And devo receber um email de confirmação com número do pedido

  Scenario: Pagamento com PIX
    When seleciono a forma de pagamento "PIX"
    And clico em "Gerar QR Code"
    Then um QR Code deve ser exibido na tela
    And o código PIX deve ser gerado com validade de "30 minutos"

  Scenario: Pagamento com cartão recusado
    When seleciono a forma de pagamento "Cartão de crédito"
    And preencho os dados com cartão inválido "4000 0000 0000 0002"
    And clico em "Finalizar pedido"
    Then devo ver a mensagem "Pagamento recusado. Verifique seus dados"
    And o pedido não deve ser criado
