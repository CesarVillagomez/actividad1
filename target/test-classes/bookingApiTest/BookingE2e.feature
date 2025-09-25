Feature: Flujo end-to-end de booking en Restful-Booker

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  Scenario: Crear, consultar, actualizar y eliminar un booking

    # 1. Crear Booking
    Given path 'booking'
    And request
      """
      {
        "firstname" : "Jim",
        "lastname" : "Brown",
        "totalprice" : 111,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2018-01-01",
          "checkout" : "2019-01-01"
        },
        "additionalneeds" : "Breakfast"
      }
      """
    When method post
    Then status 200
      * def bookingId = response.bookingid
      * print 'Booking creado con id:', book