# language: pt
Funcionalidade: Rastreamento de pedido
  Como um cliente que realizou uma compra
  Eu quero acompanhar o status do meu pedido
  Para que eu saiba quando ele será entregue

  Contexto:
    Dado que estou logado na minha conta
    E acesso a página "Meus pedidos"

  Cenário: Consulta de status de pedido em processamento
    Dado que possuo um pedido com status "Em processamento"
    Quando clico em "Rastrear pedido"
    Então devo ver o status atual "Em processamento"
    E devo ver a previsão estimada de entrega

  Cenário: Consulta de status de pedido enviado
    Dado que possuo um pedido com status "Enviado"
    Quando clico em "Rastrear pedido"
    Então devo ver o código de rastreio da transportadora
    E devo ver a data de postagem
    E devo ver a localização mais recente do pacote

  Cenário: Consulta de status de pedido em trânsito
    Dado que possuo um pedido com status "Em trânsito"
    Quando clico em "Rastrear pedido"
    Então devo ver o histórico de movimentações do pacote
    E cada movimentação deve exibir data, hora e local

  Cenário: Consulta de status de pedido entregue
    Dado que possuo um pedido com status "Entregue"
    Quando clico em "Rastrear pedido"
    Então devo ver a data e hora da entrega
    E devo ver a opção "Avaliar produto"

  Cenário: Tentativa de rastrear pedido inexistente
    Dado que informo um número de pedido que não existe
    Quando clico no botão "Buscar"
    Então devo ver a mensagem "Pedido não encontrado"

  Cenário: Rastreamento de pedido de outro usuário
    Dado que informo o número de um pedido que pertence a outro cliente
    Quando clico no botão "Buscar"
    Então devo ver a mensagem "Pedido não encontrado"
    E nenhuma informação do pedido deve ser exibida

  Cenário: Indisponibilidade temporária da transportadora
    Dado que possuo um pedido com status "Enviado"
    E o sistema da transportadora está temporariamente indisponível
    Quando clico em "Rastrear pedido"
    Então devo ver a mensagem "Não foi possível obter informações de rastreio no momento. Tente novamente mais tarde"

  Cenário: Pedido com atraso na entrega
    Dado que possuo um pedido com status "Em trânsito"
    E a data prevista de entrega já passou
    Quando clico em "Rastrear pedido"
    Então devo ver um alerta "Sua entrega está atrasada"
    E devo ver a opção de "Contatar suporte"

  Cenário: Pedido extraviado
    Dado que possuo um pedido com status "Extraviado" reportado pela transportadora
    Quando clico em "Rastrear pedido"
    Então devo ver a mensagem "Houve um problema com a entrega do seu pedido"
    E devo ver a opção "Solicitar reenvio ou reembolso"

  Esquema do Cenário: Exibição de status conforme etapa do pedido
    Dado que possuo um pedido com status "<status>"
    Quando clico em "Rastrear pedido"
    Então devo ver a etapa "<etapa>" destacada na linha do tempo de rastreio

    Exemplos:
      | status              | etapa                  |
      | Aguardando pagamento | Pagamento confirmado   |
      | Em processamento     | Pedido em preparação   |
      | Enviado               | Pedido enviado         |
      | Em trânsito           | A caminho              |
      | Entregue               | Entregue               |

  Cenário: Atualização automática do status sem recarregar a página
    Dado que estou na página de rastreamento de um pedido "Em trânsito"
    Quando o status do pedido é atualizado pela transportadora
    Então a linha do tempo de rastreio deve ser atualizada automaticamente
    E não devo precisar recarregar a página para ver a mudança
