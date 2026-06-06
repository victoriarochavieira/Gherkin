Feature: Autenticação de usuário
  Como um usuário do sistema
  Eu quero realizar login
  Para acessar minha conta

  Scenario: Login com credenciais válidas
    Given que o usuário está na página de login
    When ele informa um email válido "usuario@email.com"
    And informa uma senha válida "Senha@123"
    And clica no botão "Entrar"
    Then o sistema deve redirecioná-lo para a página inicial
    And deve exibir a mensagem "Login realizado com sucesso"

  Scenario: Login com senha inválida
    Given que o usuário está na página de login
    When ele informa um email válido "usuario@email.com"
    And informa uma senha inválida "123"
    And clica no botão "Entrar"
    Then o sistema deve exibir a mensagem "Usuário ou senha inválidos"

  Scenario: Campos obrigatórios não preenchidos
    Given que o usuário está na página de login
    When ele clica no botão "Entrar" sem preencher os campos
    Then o sistema deve exibir a mensagem "Campos obrigatórios"