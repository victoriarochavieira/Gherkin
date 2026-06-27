Feature: Busca de produtos
  Como um visitante
  Quero buscar produtos por nome ou categoria
  Para encontrar o que preciso rapidamente

  Scenario: Busca com resultado encontrado
    Given que estou na página inicial
    When digito "tênis" no campo de busca
    And pressiono Enter
    Then devo ver uma lista de produtos relacionados a "tênis"
    And cada resultado deve exibir nome, preço e imagem

  Scenario: Busca sem resultados
    Given que estou na página inicial
    When digito "xyzprodutoinexistente" no campo de busca
    And pressiono Enter
    Then devo ver a mensagem "Nenhum produto encontrado"
    And devo ver sugestões de produtos populares

  Scenario: Filtrar resultados por preço
    Given que estou na página de resultados para "tênis"
    When defino o filtro de preço de "R$ 100,00" até "R$ 300,00"
    And clico em "Aplicar filtros"
    Then todos os produtos exibidos devem ter preço entre "R$ 100,00" e "R$ 300,00"

  Scenario Outline: Ordenação dos resultados
    Given que estou na página de resultados para "tênis"
    When seleciono a ordenação "<opcao>"
    Then os produtos devem ser exibidos por "<criterio>"

    Examples:
      | opcao              | criterio                    |
      | Menor preço        | preço crescente             |
      | Maior preço        | preço decrescente           |
      | Mais vendidos      | quantidade de vendas        |
      | Melhor avaliação   | nota dos clientes           |
