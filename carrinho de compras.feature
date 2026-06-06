Feature: Carrinho de Compras

  Como um cliente da loja virtual
  Quero adicionar produtos ao carrinho
  Para finalizar minha compra

  Background:
    Given que o usuário está na página inicial

  Scenario: Adicionar produto ao carrinho com sucesso
    When ele adiciona o produto "Notebook Dell" ao carrinho
    Then o carrinho deve conter 1 item
    And o valor total deve ser atualizado corretamente

  Scenario: Remover produto do carrinho
    Given que o carrinho contém 1 produto
    When ele remove o produto do carrinho
    Then o carrinho deve ficar vazio

  Scenario Outline: Atualizar quantidade do produto
    Given que o carrinho contém 1 produto
    When ele altera a quantidade para "<quantidade>"
    Then o carrinho deve mostrar "<resultado>"

    Examples:
      | quantidade | resultado |
      | 2          | 2 itens   |
      | 3          | 3 itens   |