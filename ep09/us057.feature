Feature: EP09 - Registro y Activación de Organización
  Como usuario con rol WORKER
  Quiero registrar una nueva organización
  Para poder gestionar proyectos y miembros

  Scenario: Registrar organización con datos válidos
    Given un usuario autenticado con rol "ROLE_WORKER"
    And un payload:
      | legalName      | Constructora Andina SAC |
      | commercialName | Andina                  |
      | ruc            | 12345678901             |
      | ownerId        | 5                       |
    When invoco POST "/api/organizations" a través del gateway
    Then la respuesta es 201 Created
    And el body muestra la organización creada con ownerId = 5
