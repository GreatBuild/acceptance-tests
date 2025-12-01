Feature: EP07 - Registro de Solicitudes de Cambio
  Como cliente (contractingEntity) del proyecto
  Quiero registrar una solicitud de cambio
  Para que el coordinador la evalúe

  Scenario: Registrar solicitud de cambio en proyecto no aprobado
    Given un usuario autenticado con rol "ROLE_CLIENT" y contractingEntity del proyecto 15
    And un payload:
      | projectId     | 15                    |
      | title         | Cambio de alcance     |
      | justification | Ajustar entregables   |
    When invoco POST "/api/change-process" a través del gateway
    Then la respuesta es 201 Created
    And el body muestra "status" = "PENDING" y "projectId" = 15
