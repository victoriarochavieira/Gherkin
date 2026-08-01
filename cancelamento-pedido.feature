# language: pt
Funcionalidade: Cancelamento de pedido
  Como um cliente que realizou uma compra
  Eu quero poder cancelar meu pedido
  Para que eu não precise receber um produto que não desejo mais

  Contexto:
    Dado que estou logado na minha conta
    E acesso a página "Meus pedidos"

  Cenário: Cancelamento de pedido ainda não enviado
    Dado que possuo um pedido com status "Em processamento"
    Quando clico no botão "Cancelar pedido"
    E confirmo o cancelamento
    Então devo ver a mensagem "Pedido cancelado com sucesso"
    E o status do pedido deve mudar para "Cancelado"

  Cenário: Tentativa de cancelamento de pedido já enviado
    Dado que possuo um pedido com status "Enviado"
    Quando acesso os detalhes do pedido
    Então o botão "Cancelar pedido" não deve estar disponível
    E devo ver a mensagem "Este pedido já foi enviado e não pode mais ser cancelado"

  Cenário: Tentativa de cancelamento de pedido já entregue
    Dado que possuo um pedido com status "Entregue"
    Quando acesso os detalhes do pedido
    Então o botão "Cancelar pedido" não deve estar disponível
    E devo ver a opção "Solicitar devolução" no lugar do cancelamento

  Cenário: Tentativa de cancelamento de pedido já cancelado
    Dado que possuo um pedido com status "Cancelado"
    Quando acesso os detalhes do pedido
    Então o botão "Cancelar pedido" não deve estar disponível

  Cenário: Cancelamento com reembolso automático
    Dado que possuo um pedido pago com cartão de crédito e status "Em processamento"
    Quando cancelo o pedido
    E confirmo o cancelamento
    Então devo ver a mensagem "Pedido cancelado. O reembolso será processado em até 7 dias úteis"
    E uma solicitação de estorno deve ser registrada para o mesmo cartão utilizado

  Cenário: Cancelamento de pedido pago via boleto
    Dado que possuo um pedido pago via boleto e status "Em processamento"
    Quando cancelo o pedido
    E confirmo o cancelamento
    Então devo ver a mensagem "Pedido cancelado. Informe seus dados bancários para receber o reembolso"

  Cenário: Cancelamento sem confirmação (usuário desiste da ação)
    Dado que possuo um pedido com status "Em processamento"
    Quando clico no botão "Cancelar pedido"
    E clico em "Voltar" na tela de confirmação
    Então o pedido não deve ser cancelado
    E o status deve permanecer "Em processamento"

  Cenário: Cancelamento parcial de itens do pedido
    Dado que possuo um pedido com múltiplos itens e status "Em processamento"
    Quando seleciono apenas um dos itens para cancelamento
    E confirmo o cancelamento do item selecionado
    Então apenas o item selecionado deve ser cancelado
    E os demais itens devem manter o status "Em processamento"
    E o valor do pedido deve ser recalculado

  Esquema do Cenário: Regras de cancelamento por status do pedido
    Dado que possuo um pedido com status "<status>"
    Quando acesso os detalhes do pedido
    Então o botão "Cancelar pedido" deve estar "<disponibilidade>"

    Exemplos:
      | status            | disponibilidade |
      | Aguardando pagamento | visível        |
      | Em processamento    | visível        |
      | Enviado              | oculto         |
      | Entregue              | oculto         |
      | Cancelado             | oculto         |

  Cenário: Falha de comunicação com o sistema de pagamento durante o cancelamento
    Dado que possuo um pedido com status "Em processamento"
    E o sistema de pagamento está temporariamente indisponível
    Quando tento cancelar o pedido
    Então devo ver a mensagem "Não foi possível processar o cancelamento no momento. Tente novamente mais tarde"
    E o status do pedido deve permanecer inalterado
