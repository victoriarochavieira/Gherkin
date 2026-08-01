# language: pt
Funcionalidade: Recuperação de senha
  Como um usuário que esqueceu sua senha
  Eu quero solicitar a redefinição da minha senha
  Para que eu possa recuperar o acesso à minha conta

  Contexto:
    Dado que estou na página de login
    E clico no link "Esqueci minha senha"

  Cenário: Solicitação de recuperação com e-mail cadastrado
    Dado que informo um e-mail cadastrado no sistema
    Quando clico no botão "Enviar"
    Então devo ver a mensagem "Um link de redefinição foi enviado para o seu e-mail"
    E um e-mail com o link de redefinição deve ser enviado para o endereço informado

  Cenário: Solicitação de recuperação com e-mail não cadastrado
    Dado que informo um e-mail que não está cadastrado no sistema
    Quando clico no botão "Enviar"
    Então devo ver a mensagem "Não encontramos uma conta com este e-mail"
    E nenhum e-mail deve ser enviado

  Cenário: Solicitação de recuperação com e-mail em formato inválido
    Dado que informo um e-mail em um formato inválido, como "usuario@"
    Quando clico no botão "Enviar"
    Então devo ver a mensagem "Informe um e-mail válido"
    E o botão "Enviar" deve permanecer desabilitado até a correção

  Cenário: Solicitação de recuperação com campo de e-mail vazio
    Dado que deixo o campo de e-mail em branco
    Quando clico no botão "Enviar"
    Então devo ver a mensagem "O campo de e-mail é obrigatório"

  Cenário: Redefinição de senha com link válido e dentro do prazo
    Dado que acesso o link de redefinição recebido por e-mail
    E o link ainda está dentro do prazo de validade
    Quando informo uma nova senha válida
    E confirmo a nova senha corretamente
    E clico no botão "Redefinir senha"
    Então devo ver a mensagem "Senha redefinida com sucesso"
    E devo conseguir fazer login com a nova senha

  Cenário: Tentativa de redefinição com link expirado
    Dado que acesso um link de redefinição que já expirou
    Quando tento informar uma nova senha
    Então devo ver a mensagem "Este link expirou. Solicite uma nova redefinição de senha"
    E devo ser redirecionado para a tela de solicitação de recuperação

  Cenário: Tentativa de redefinição com link já utilizado
    Dado que acesso um link de redefinição que já foi utilizado anteriormente
    Quando tento informar uma nova senha
    Então devo ver a mensagem "Este link não é mais válido"

  Cenário: Nova senha e confirmação não coincidem
    Dado que acesso o link de redefinição válido
    Quando informo uma nova senha
    E informo uma confirmação de senha diferente
    E clico no botão "Redefinir senha"
    Então devo ver a mensagem "As senhas não coincidem"
    E a senha não deve ser alterada

  Esquema do Cenário: Nova senha não atende aos critérios de segurança
    Dado que acesso o link de redefinição válido
    Quando informo a nova senha "<senha>"
    E confirmo a mesma senha
    E clico no botão "Redefinir senha"
    Então devo ver a mensagem "<mensagem>"

    Exemplos:
      | senha      | mensagem                                              |
      | 123        | A senha deve ter no mínimo 8 caracteres               |
      | abcdefgh   | A senha deve conter ao menos um número                |
      | 12345678   | A senha deve conter ao menos uma letra                |
      | senha123   | A senha deve conter ao menos um caractere especial    |

  Cenário: Múltiplas solicitações de recuperação para o mesmo e-mail
    Dado que solicito a recuperação de senha para um e-mail cadastrado
    E solicito novamente a recuperação para o mesmo e-mail antes do primeiro link expirar
    Quando acesso o primeiro link enviado
    Então devo ver a mensagem "Este link não é mais válido"
    E apenas o link mais recente deve funcionar para redefinição
