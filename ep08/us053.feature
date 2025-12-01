Feature: EP08 - Evaluación y Decisión del Proceso de Cambio
  Como coordinador del proyecto
  Quiero responder solicitudes de cambio pendientes
  Para aprobar o rechazar el ajuste solicitado

  Scenario: Aprobar solicitud de cambio pendiente
    Given un usuario autenticado con rol "ROLE_WORKER" coordinador del proyecto 15
    And existe una solicitud de cambio con id 30 en estado PENDING
    And un payload:
      | response | Aprobado, ajustar cronograma |
      | status   | APPROVED                    |
    When invoco PATCH "/api/change-process/30" a través del gateway
    Then la respuesta es 200 OK
    And el body muestra "status" = "APPROVED" y "response" con la justificación del coordinador
