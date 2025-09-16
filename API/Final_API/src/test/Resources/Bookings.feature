Feature: Booking endpoint

  Scenario: GET all bookings
    Given I perform a GET call to the booking endpoint
    Then I verify that the status code is 200



  Scenario Outline: POST a new booking with invalid bookingdates
    Given I perform a POST call to the booking endpoint with the following data
      | <firstname> | <lastname> | <totalprice> | <depositpaid> | <checkin> | <checkout> | <additionalneeds> |
    Then I verify that the status code is 400

    Examples:
      | firstname | lastname | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | Inicio     | Mundial    | 10        | true        | 2026-06-11 | 2005-04-06 | Breakfast       |

  Scenario Outline: POST a new booking
    Given I perform a POST call to the booking endpoint with the following data
      | <firstname> | <lastname> | <totalprice> | <depositpaid> | <checkin> | <checkout> | <additionalneeds> |
    Then I verify that the status code is 200
    And I verify that the field "booking.firstname" contains "<firstname>"

    Examples:
      | firstname | lastname | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | Pedri     | González  | 100       | true        | 2022-04-21 | 2028-09-08 | Breakfast       |

  Scenario: GET booking by inexistent id
    Given I perform a GET call to the booking endpoint with id "79250"
    Then I verify that the status code is 404

  Scenario: GET booking by letters with id
    Given I perform a GET call to the booking endpoint with id "Barcelona"
    Then I verify that the status code is 404


  Scenario Outline: POST a new booking with negative totalprice
    Given I perform a POST call to the booking endpoint with the following data
      | <firstname> | <lastname> | <totalprice> | <depositpaid> | <checkin> | <checkout> | <additionalneeds> |
    Then I verify that the status code is 200

    Examples:
      | firstname | lastname | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | Pedri     | González  | -100       | true        | 2022-04-21 | 2028-09-08 | Breakfast       |



