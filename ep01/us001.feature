Feature: EP01 - Gestión de Proyectos
  Como coordinador de una organización
  Quiero crear y consultar proyectos
  Para iniciar su ejecución con la información mínima

  Scenario: Crear proyecto con datos válidos
    Given un usuario autenticado con rol "ROLE_WORKER" y owner de la organización 5
    And un payload de creación de proyecto:
      | projectName            | Nuevo Proyecto |
      | description            | Proyecto demo  |
      | endDate                | 2025-12-31     |
      | organizationId         | 5              |
      | contractingEntityEmail | client@acme.io |
    When invoco POST "/api/projects" a través del gateway
    Then la respuesta es 201 Created
    And el body incluye "projectName" = "Nuevo Proyecto" y "status" = "BASIC_STUDIES"
    And el proyecto queda asociado a la organización 5

  Scenario: Obtener proyectos propios por organización
    Given un usuario autenticado con rol "ROLE_WORKER" miembro de la organización 5
    When invoco GET "/api/projects/organization/5/my-projects" a través del gateway
    Then la respuesta es 200 OK
    And el body retorna la lista de proyectos donde el usuario es contractor o miembro
