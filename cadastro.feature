Feature: Cadastro de usuário
  Como visitante
  Eu quero criar uma conta
  Para acessar o sistema

  Scenario: Cadastro com dados válidos
    Given que o usuário está na página de cadastro
    When ele preenche o nome "Maria Silva"
    And preenche o email "maria@email.com"
    And preenche a senha "Senha@123"
    And confirma a senha "Senha@123"
    And clica no botão "Cadastrar"
    Then o sistema deve exibir a mensagem "Cadastro realizado com sucesso"

  Scenario: Cadastro com email já existente
    Given que já existe um usuário com email "maria@email.com"
    When ele tenta se cadastrar novamente com o mesmo email
    Then o sistema deve exibir a mensagem "Email já cadastrado"

  Scenario: Senhas diferentes
    Given que o usuário está na página de cadastro
    When ele preenche a senha "Senha@123"
    And confirma a senha "Senha@321"
    Then o sistema deve exibir a mensagem "As senhas não conferem"