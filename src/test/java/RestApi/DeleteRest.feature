Feature: Eliminar un objeto en RestAPI

  Background:
    * url 'https://api.restful-api.dev'
    * header Accept = 'application/json'

  Scenario: Eliminar objeto por Id
    * def objectId = 'ff8081819782e69e019979cf763518fe'
    Given path 'objects', objectId
    When method delete
    Then status 200
    * print 'Objeto eliminado con id:', objectId
