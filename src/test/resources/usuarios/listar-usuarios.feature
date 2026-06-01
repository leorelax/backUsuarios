Feature: Listar Usuarios
  Como administrador del sistema
  Quiero obtener la lista de usuarios registrados
  Para conocer los usuarios activos en el sistema

  Background:
    * url baseUrl

  Scenario: Obtener lista de usuarios exitosamente
    Given path '/usuarios'
    When method GET
    Then status 200
    And match response contains { quantidade: '#number' }
    And match response contains { usuarios: '#array' }

  Scenario: Filtrar usuarios por nombre
    Given path '/usuarios'
    And param nome = 'Fulano'
    When method GET
    Then status 200
    And match response contains { quantidade: '#number' }

  Scenario: Filtrar usuarios por administrador
    Given path '/usuarios'
    And param administrador = 'true'
    When method GET
    Then status 200
    And match response.quantidade == '#number'