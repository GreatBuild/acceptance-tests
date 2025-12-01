Feature: EP11 - Gestión de Invitaciones a la Organización
  Como contractor
  Quiero ver y cancelar invitaciones emitidas
  Para controlar quién puede unirse

  Scenario: Listar invitaciones emitidas por organización
    Given un usuario autenticado con rol "ROLE_WORKER" contractor de la organización 8
    When invoco GET "/api/invitations?organizationId=8&status=PENDING" a través del gateway
    Then la respuesta es 200 OK
    And el body incluye las invitaciones pendientes de la organización 8

  Scenario: Cancelar invitación pendiente
    Given un usuario autenticado con rol "ROLE_WORKER" contractor de la organización 8
    And existe una invitación con id 51 en estado PENDING
    When invoco DELETE "/api/invitations/51" a través del gateway
    Then la respuesta es 204 No Content
    And la invitación deja de estar disponible para aceptación
