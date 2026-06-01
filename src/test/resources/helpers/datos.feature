Feature: Generación de datos de prueba

  Scenario: Generar usuario aleatorio
    * def timestamp = java.lang.System.currentTimeMillis()
    * def email = 'usuario' + timestamp + '@teste.com'
    * def nombre = 'Usuario Test ' + timestamp
    * def password = 'jona12345'
    * def administrador = 'true'

    * def usuarioNuevo =
      """
      {
        "nome": "#(nombre)",
        "email": "#(email)",
        "password": "#(password)",
        "administrador": "#(administrador)"
      }
      """