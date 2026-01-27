# API Documentation - ROD'S Car Company

Complete API reference for the Car Company backend.

## Base URL
```
http://localhost:8080/api
```

## Authentication

Most endpoints require JWT authentication. Include the token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

---

## Authentication Endpoints

### Register User
**POST** `/auth/register`

Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe",
  "phone": "1234567890",
  "address": "123 Main St",
  "city": "New York"
}
```

**Response:** `200 OK`
```json
{
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "role": "CUSTOMER",
  "userId": 1
}
```

**Errors:**
- `400` - Validation error or email already exists
- `500` - Server error

---

### Login
**POST** `/auth/login`

Authenticate and receive JWT token.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:** `200 OK`
```json
{
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "role": "CUSTOMER",
  "userId": 1
}
```

**Errors:**
- `401` - Invalid credentials
- `400` - Validation error

---

## Car Endpoints

### Get All Cars
**GET** `/cars`

Get all cars in the system. **Public endpoint** - no authentication required.

**Query Parameters:**
- `type` (optional) - Filter by car type (SEDAN, SUV, etc.)
- `forRent` (optional) - Filter cars available for rent (true/false)
- `forSale` (optional) - Filter cars available for sale (true/false)

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "make": "Toyota",
    "model": "Corolla",
    "year": 2020,
    "price": 15000.0,
    "status": "AVAILABLE",
    "available": true,
    "type": "SEDAN",
    "forRent": true,
    "forSale": true,
    "color": "White",
    "fuelType": "Gasoline",
    "mileage": 25000,
    "description": "Well-maintained Toyota Corolla",
    "imageUrl": null
  }
]
```

---

### Get Available Cars
**GET** `/cars/available`

Get only available cars. **Public endpoint**.

**Response:** `200 OK` - Array of available cars

---

### Get Cars for Rent
**GET** `/cars/for-rent`

Get cars available for rental. **Public endpoint**.

**Response:** `200 OK` - Array of cars for rent

---

### Get Cars for Sale
**GET** `/cars/for-sale`

Get cars available for purchase. **Public endpoint**.

**Response:** `200 OK` - Array of cars for sale

---

### Get Car by ID
**GET** `/cars/{id}`

Get a specific car by ID. **Public endpoint**.

**Response:** `200 OK`
```json
{
  "id": 1,
  "make": "Toyota",
  "model": "Corolla",
  ...
}
```

**Errors:**
- `404` - Car not found

---

### Create Car
**POST** `/cars`

Create a new car. **Admin only**.

**Request Body:**
```json
{
  "make": "BMW",
  "model": "3 Series",
  "year": 2021,
  "price": 35000.0,
  "type": "LUXURY",
  "forRent": true,
  "forSale": true,
  "color": "Blue",
  "fuelType": "Gasoline",
  "mileage": 15000,
  "description": "Luxury sedan"
}
```

**Response:** `200 OK` - Created car object

**Errors:**
- `403` - Forbidden (not admin)
- `400` - Validation error

---

### Update Car
**PUT** `/cars/{id}`

Update an existing car. **Admin only**.

**Request Body:** Same as create car

**Response:** `200 OK` - Updated car object

---

### Update Car Status
**PUT** `/cars/{id}/status`

Update car status. **Admin only**.

**Request Body:**
```json
"AVAILABLE"
```

**Status Values:** `AVAILABLE`, `RENTED`, `SOLD`

**Response:** `200 OK` - Updated car object

---

### Delete Car
**DELETE** `/cars/{id}`

Delete a car. **Admin only**.

**Response:** `204 No Content`

---

## Booking Endpoints

### Get All Bookings
**GET** `/bookings`

Get all bookings. **Admin** sees all bookings, **customers** see only their own.

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "car": { ... },
    "user": { ... },
    "startDate": "2024-02-01",
    "endDate": "2024-02-05",
    "status": "PENDING",
    "totalPrice": 600.0,
    "bookingDate": "2024-01-15T10:00:00",
    "notes": "Need GPS"
  }
]
```

---

### Get My Bookings
**GET** `/bookings/my-bookings`

Get current user's bookings. **Authenticated users**.

**Response:** `200 OK` - Array of user's bookings

---

### Get Booking by ID
**GET** `/bookings/{id}`

Get a specific booking. Users can only view their own bookings unless admin.

**Response:** `200 OK` - Booking object

**Errors:**
- `403` - Forbidden (not your booking)
- `404` - Booking not found

---

### Create Booking
**POST** `/bookings`

Create a new rental booking. **Authenticated users**.

**Request Body:**
```json
{
  "carId": 1,
  "startDate": "2024-02-01",
  "endDate": "2024-02-05",
  "notes": "Need GPS navigation"
}
```

**Response:** `200 OK`
```json
{
  "id": 1,
  "car": { ... },
  "user": { ... },
  "startDate": "2024-02-01",
  "endDate": "2024-02-05",
  "status": "PENDING",
  "totalPrice": 600.0,
  "bookingDate": "2024-01-15T10:00:00",
  "notes": "Need GPS navigation"
}
```

**Errors:**
- `400` - Car not available, invalid dates, or validation error
- `401` - Unauthorized

---

### Update Booking Status
**PUT** `/bookings/{id}/status`

Update booking status. **Admin only**.

**Request Body:**
```json
"CONFIRMED"
```

**Status Values:** `PENDING`, `CONFIRMED`, `ACTIVE`, `COMPLETED`, `CANCELLED`

**Response:** `200 OK` - Updated booking

---

### Delete Booking
**DELETE** `/bookings/{id}`

Delete a booking. **Admin only**.

**Response:** `204 No Content`

---

## Purchase Endpoints

### Get My Purchases
**GET** `/purchases/my-purchases`

Get current user's purchases. **Authenticated users**.

**Response:** `200 OK`
```json
[
  {
    "id": 1,
    "car": { ... },
    "user": { ... },
    "price": 35000.0,
    "status": "PENDING",
    "purchaseDate": "2024-01-15T10:00:00",
    "paymentMethod": "Credit Card",
    "notes": null
  }
]
```

---

### Get All Purchases
**GET** `/purchases`

Get all purchases. **Authenticated users**.

**Response:** `200 OK` - Array of all purchases

---

### Get Purchase by ID
**GET** `/purchases/{id}`

Get a specific purchase.

**Response:** `200 OK` - Purchase object

---

### Create Purchase
**POST** `/purchases`

Create a new purchase. **Authenticated users**.

**Request Body:**
```json
{
  "carId": 1,
  "paymentMethod": "Credit Card",
  "notes": "Financing approved"
}
```

**Response:** `200 OK`
```json
{
  "id": 1,
  "car": { ... },
  "user": { ... },
  "price": 35000.0,
  "status": "PENDING",
  "purchaseDate": "2024-01-15T10:00:00",
  "paymentMethod": "Credit Card",
  "notes": "Financing approved"
}
```

**Errors:**
- `400` - Car not available for sale or validation error
- `401` - Unauthorized

---

### Update Purchase Status
**PUT** `/purchases/{id}/status`

Update purchase status.

**Request Body:**
```json
"COMPLETED"
```

**Status Values:** `PENDING`, `COMPLETED`, `CANCELLED`

**Response:** `200 OK` - Updated purchase

---

### Delete Purchase
**DELETE** `/purchases/{id}`

Delete a purchase.

**Response:** `204 No Content`

---

## Admin Endpoints

### Get Dashboard Statistics
**GET** `/admin/stats`

Get admin dashboard statistics. **Admin only**.

**Response:** `200 OK`
```json
{
  "totalCars": 50,
  "availableCars": 35,
  "rentedCars": 10,
  "soldCars": 5,
  "totalBookings": 120,
  "activeBookings": 8,
  "totalPurchases": 45,
  "completedPurchases": 40,
  "totalRevenue": 1250000.0,
  "totalRentalRevenue": 50000.0,
  "totalRevenueCombined": 1300000.0
}
```

---

## Error Responses

All endpoints may return these error responses:

### 400 Bad Request
```json
{
  "error": "Error message",
  "fieldName": "Validation error message"
}
```

### 401 Unauthorized
```json
{
  "error": "Unauthorized"
}
```

### 403 Forbidden
```json
{
  "error": "Access denied"
}
```

### 404 Not Found
```json
{
  "error": "Resource not found"
}
```

### 500 Internal Server Error
```json
{
  "error": "An unexpected error occurred",
  "message": "Detailed error message"
}
```

---

## Data Models

### Car Types
- `SEDAN`
- `SUV`
- `HATCHBACK`
- `LUXURY`
- `COUPE`
- `CONVERTIBLE`
- `TRUCK`

### Car Status
- `AVAILABLE` - Car is available
- `RENTED` - Car is currently rented
- `SOLD` - Car has been sold

### Booking Status
- `PENDING` - Booking is pending approval
- `CONFIRMED` - Booking is confirmed
- `ACTIVE` - Booking is currently active
- `COMPLETED` - Booking is completed
- `CANCELLED` - Booking is cancelled

### Purchase Status
- `PENDING` - Purchase is pending
- `COMPLETED` - Purchase is completed
- `CANCELLED` - Purchase is cancelled

### User Roles
- `CUSTOMER` - Regular customer
- `ADMIN` - Administrator

---

## Rate Limiting

Currently no rate limiting is implemented. For production, consider adding rate limiting.

## CORS

CORS is configured to allow requests from:
- `http://localhost:3000`
- `http://127.0.0.1:3000`

For production, update CORS configuration in `WebConfig.java`.

---

**Last Updated:** 2024

