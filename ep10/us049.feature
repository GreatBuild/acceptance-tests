Feature: EP10 - Gestión de Invitaciones y Miembros de la Organización
  Como contractor de la organización
  Quiero invitar usuarios y gestionar su incorporación
  Para ampliar el equipo de trabajo

  Scenario: Enviar invitación a un usuario por email
    Given un usuario autenticado con rol "ROLE_WORKER" contractor de la organización 8
    And un payload de invitación:
      | organizationId | 8                 |
      | email          | nuevo@acme.com    |
      | role           | MEMBER            |
    When invoco POST "/api/invitations" a través del gateway
    Then la respuesta es 201 Created
    And la invitación queda registrada para la organización 8

  Scenario: Aceptar invitación pendiente
    Given un usuario autenticado con rol "ROLE_WORKER" que tiene una invitación pendiente con id 50
    When invoco POST "/api/invitations/50/accept" a través del gateway
    Then la respuesta es 200 OK
    And el usuario queda agregado como miembro de la organización asociada
