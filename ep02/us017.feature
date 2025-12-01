Feature: EP02 - Gestión del Equipo del Proyecto
  Como coordinador
  Quiero administrar los miembros del proyecto
  Para controlar quién puede colaborar

  Scenario: Agregar miembro al proyecto
    Given un usuario autenticado con rol "ROLE_WORKER" coordinador del proyecto 10
    And un payload:
      | userId    | 7            |
      | role      | SPECIALIST   |
      | specialty | CIVIL        |
    When invoco POST "/api/projects/10/members" a través del gateway
    Then la respuesta es 201 Created
    And el miembro 7 queda asociado al proyecto 10 con rol SPECIALIST

  Scenario: Eliminar miembro del proyecto
    Given un usuario autenticado con rol "ROLE_WORKER" coordinador del proyecto 10
    And existe el miembro con id 22 en el proyecto 10
    When invoco DELETE "/api/projects/10/members/22" a través del gateway
    Then la respuesta es 204 No Content
    And el miembro 22 deja de figurar en la lista de miembros del proyecto 10
