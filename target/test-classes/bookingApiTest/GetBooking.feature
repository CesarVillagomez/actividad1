Feature: Obtener todas las reservas

  Scenario: obtener todas las reservas validas
    Given url 'https://restful-booker.herokuapp.com/booking'
    When method get
    Then status 200


