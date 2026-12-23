# Task 04 - Acceptance Criteria

Acceptance criteria describe the conditions that must be satisfied for a user story to be accepted. The following criteria use the Given-When-Then format.

## US01 - Browse Grocery Categories

- **Given** the customer opens the application,
- **When** the customer selects the Browse Categories option,
- **Then** the available grocery categories should be displayed.

## US02 - Search for Groceries

- **Given** the customer is on the product page,
- **When** the customer enters a product name in the search box,
- **Then** matching products should be displayed.

## US05 - Add Products to Cart

- **Given** the customer selects an available product,
- **When** the customer clicks the Add to Cart button,
- **Then** the selected product should be added to the shopping cart.

## US08 - Online Payment Failure

- **Given** the customer's cart contains products,
- **When** the payment transaction fails,
- **Then** a payment failure message should be displayed and the order should not be marked as paid.
- The cart should remain available so that the customer can try again.

## US11 - Track Order Status

- **Given** the customer has placed an order,
- **When** the customer opens the order tracking section,
- **Then** the current order status should be displayed.

## Conclusion

Acceptance criteria make each user story understandable and provide a clear basis for development and testing.
