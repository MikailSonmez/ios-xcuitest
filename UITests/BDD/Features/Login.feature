Feature: Login Functionality

  Background:
    Given the app is launched

  Scenario: Valid login
    When I login with valid credentials
    Then I should see home screen

  Scenario: Invalid login
    When I login with invalid credentials
    Then I should see error message