Feature: Carrinho de compras
  Como cliente
  Eu quero adicionar produtos ao carrinho
  Para realizar uma compra

  Scenario: Adicionar produto ao carrinho
    Given que o usuário está na página de um produto
    When ele clica no botão "Adicionar ao carrinho"
    Then o produto deve ser adicionado ao carrinho
    And o contador do carrinho deve ser atualizado

  Scenario: Remover produto do carrinho
    Given que o usuário possui um produto no carrinho
    When ele clica no botão "Remover"
    Then o produto deve ser removido do carrinho
    And o carrinho deve ficar vazio

  Scenario: Finalizar compra com carrinho vazio
    Given que o carrinho está vazio
    When o usuário tenta finalizar a compra
    Then o sistema deve exibir a mensagem "Carrinho vazio"