Feature: Actualizar Usuario
  Como administrador del sistema
  Quiero actualizar la información de un usuario existente
  Para mantener los datos actualizados en el sistema

  Background:
    * url baseUrl

  Scenario: Actualizar usuario existente con datos válidos
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos.usuarioNuevo
    When method POST
    Then status 201
    * def usuarioId = response._id

    * def datosActualizados = call read('classpath:helpers/datos.feature')
    Given path '/usuarios/' + usuarioId
    And request datosActualizados.usuarioNuevo
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

  Scenario: Actualizar usuario con ID inexistente crea nuevo usuario
    * def datos = call read('classpath:helpers/datos.feature')
    Given path '/usuarios/id-inexistente-999'
    And request datos.usuarioNuevo
    When method PUT
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'

  Scenario: Actualizar usuario con email ya utilizado por otro usuario
    * def datos1 = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos1.usuarioNuevo
    When method POST
    Then status 201
    * def emailExistente = datos1.email

    * def datos2 = call read('classpath:helpers/datos.feature')
    Given path '/usuarios'
    And request datos2.usuarioNuevo
    When method POST
    Then status 201
    * def idUsuario2 = response._id

    Given path '/usuarios/' + idUsuario2
    And request
      """
      {
        "nome": "Usuario Actualizado",
        "email": "#(emailExistente)",
        "password": "senha@123",
        "administrador": "false"
      }
      """
    When method PUT
    Then status 400
    And match response.message == 'Este email já está sendo usado'