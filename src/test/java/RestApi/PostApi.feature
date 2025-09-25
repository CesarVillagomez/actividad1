Feature: Crear un objeto en RestAPI

  Background:
    * url 'https://api.restful-api.dev'
    * header Content-Type = 'application/json'

  Scenario: Crear un objeto exitosamente
    Given path 'objects'
    And request
      """
      {
        "name": "Laptop Cesar",
        "data": {
          "year": 2025,
          "price": 1500,
          "CPU model": "Intel Core i7",
          "Hard disk size": "1 TB"
        }
      }
      """
    When method post
    Then status 200
    And match response.name == "Laptop Cesar"
    * def objectId = response.id
    * print 'Objeto creado con id:', objectId
