Feature: Actualizar un objeto en RestAPI

  Background:
    * url 'https://api.restful-api.dev'
    * header Content-Type = 'application/json'

  Scenario: Actualizar objeto existente
    * def objectId = 'ff8081819782e69e019979cf763518fe'
    Given path 'objects', objectId
    And request
      """
      {
        "name": "Laptop Cesar Actualizada",
        "data": {
          "year": 2025,
          "price": 1800,
          "CPU model": "Intel Core i9",
          "Hard disk size": "2 TB"
        }
      }
      """
    When method put
    Then status 200
    And match response.name == "Laptop Cesar Actualizada"
    * print 'Objeto actualizado:', response
