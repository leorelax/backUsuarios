Feature: Buscar Usuario por ID
  Como administrador del sistema
  Quiero buscar un usuario específico por su ID
  Para consultar o verificar su información

  Background:
    * url baseUrl

  Scenario: Buscar usuario existente por ID
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos.usuarioNuevo
    When method POST
    Then status 201
    * def usuarioId = response._id

    Given path '/usuarios/' + usuarioId
    When method GET
    Then status 200
    And match response == read('classpath:helpers/schema-usuario.json')
    And match response._id == usuarioId

  Scenario: Buscar usuario con ID inexistente
    Given path '/usuarios/aaaaaaaaaaaaaaaa'
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'