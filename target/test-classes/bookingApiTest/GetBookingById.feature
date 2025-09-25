Feature: Obtener booking por Id en Restful-Booker

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Accept = 'application/json'

  Scenario: Obtener booking con id
    Given path 'booking', 1207
    When method get
    Then status 200
    And match response.firstname == "Jim"
    And match response.lastname == "Brown"
    * print 'Booking obtenido:', response