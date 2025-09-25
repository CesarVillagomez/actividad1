Feature: Obtener todos los objetos de RestAPI

  Scenario: Obtener lista de objetos
    Given url 'https://api.restful-api.dev/objects'
    When method get
    Then status 200
    * print 'Respuesta GET:', response
