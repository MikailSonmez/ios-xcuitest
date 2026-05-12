Feature: Checkout Flow

  Background:
    Given the app is launched

  Scenario: Successful checkout
    When I login with valid user
    And I add product to cart
    And I proceed to checkout
    Then I should see order confirmation screen

  Scenario: Checkout without login
    When I add product to cart
    And I proceed to checkout
    Then I should see login required message