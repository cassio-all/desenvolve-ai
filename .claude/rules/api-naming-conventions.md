# API Naming Conventions

## Paths

```text
/customers
/customers/{customerId}
/customers/{customerId}/orders
/payment-methods
```

## Query params

```text
limit
pageToken
sort
status
createdAtFrom
createdAtTo
```

## Headers

```text
Authorization
X-Correlation-Id
Idempotency-Key
If-Match
ETag
Retry-After
```

## Schemas

```text
Customer
CreateCustomerRequest
UpdateCustomerRequest
CustomerResponse
ListCustomersResponse
ProblemDetails
```

## operationId

```text
listCustomers
createCustomer
getCustomerById
updateCustomer
deleteCustomer
```

## Events

```text
commerce.order.created.v1
billing.payment.failed.v1
identity.user.locked.v1
```
