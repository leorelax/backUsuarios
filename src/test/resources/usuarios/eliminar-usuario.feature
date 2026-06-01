Feature: Eliminar Usuario
  Como administrador del sistema
  Quiero eliminar usuarios del sistema
  Para mantener limpia la base de datos de usuarios

  Background:
    * url baseUrl

  Scenario: Eliminar usuario existente exitosamente
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos.usuarioNuevo
    When method POST
    Then status 201
    * def usuarioId = response._id

    Given path '/usuarios/' + usuarioId
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

  Scenario: Eliminar usuario con ID inexistente
    Given path '/usuarios/id-que-no-existe-abc'
    When method DELETE
    Then status 200
    And match response.message == 'Nenhum registro excluído'