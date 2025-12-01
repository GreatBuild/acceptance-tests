Feature: EP15 - Login de cuenta
  Como usuario registrado
  Quiero iniciar sesión en la plataforma
  Para acceder a las funcionalidades protegidas

  Scenario: Login con credenciales válidas
    Given un payload de login:
      | email    | ana@example.com |
      | password | Secreta123!     |
    When invoco POST "/api/auth/login" a través del gateway
    Then la respuesta es 200 OK
    And el body incluye un token JWT en el campo "token"
