Feature: Registrar Usuario
  Como administrador del sistema
  Quiero registrar nuevos usuarios en la API
  Para ampliar la base de usuarios del sistema

  Background:
    * url baseUrl

  Scenario: Registrar usuario con datos válidos
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos.usuarioNuevo
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'

  Scenario: Registrar usuario con email ya existente
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos.usuarioNuevo
    When method POST
    Then status 201
    * def emailDuplicado = datos.email

    Given path '/usuarios'
    And request
      """
      {
        "nome": "Otro Usuario",
        "email": "#(emailDuplicado)",
        "password": "senha@123",
        "administrador": "true"
      }
      """
    When method POST
    Then status 400
    And match response.message == 'Este email já está sendo usado'

  Scenario: Registrar usuario sin campo obligatorio - email
    Given path '/usuarios'
    And request
      """
      {
        "nome": "Usuario Sin Email",
        "password": "senha@123",
        "administrador": "true"
      }
      """
    When method POST
    Then status 400
    And match response.email == '#string'

  Scenario: Registrar usuario con email inválido
    Given path '/usuarios'
    And request
      """
      {
        "nome": "Usuario Email Invalido",
        "email": "email-sin-formato",
        "password": "senha@123",
        "administrador": "true"
      }
      """
    When method POST
    Then status 400
    And match response.email == '#string'