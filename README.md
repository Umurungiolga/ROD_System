# ROD'S Car Company - Full Stack Application

A production-ready car rental and sales platform built with **Next.js**, **Spring Boot**, and **PostgreSQL**.

## 🚀 Features

### Core Functionality
- ✅ **User Authentication** - JWT-based secure authentication
- ✅ **Car Listings** - Browse cars for rent and sale
- ✅ **Rental Bookings** - Book cars for rental with date selection
- ✅ **Car Purchases** - Buy cars directly through the platform
- ✅ **Admin Dashboard** - Complete admin panel with analytics
- ✅ **User Management** - Customer and admin roles
- ✅ **Responsive UI** - Modern, mobile-friendly interface

### Technical Features
- ✅ **JWT Authentication** - Secure token-based auth
- ✅ **RESTful API** - Clean Spring Boot backend
- ✅ **Database Relationships** - Proper JPA relationships
- ✅ **Input Validation** - DTO validation on all endpoints
- ✅ **Error Handling** - Global exception handler
- ✅ **CORS Configuration** - Proper cross-origin setup
- ✅ **Docker Support** - Full containerization

## 📋 Prerequisites

- **Java 17+**
- **Node.js 18+**
- **PostgreSQL 15+** (or use Docker)
- **Maven 3.6+**
- **Docker & Docker Compose** (optional, recommended)

## 🏗️ Project Structure

```
ROD's/
├── backend/                 # Spring Boot API
│   ├── src/main/java/
│   │   └── com/rods/carcompany/
│   │       ├── config/      # Security, CORS, Data init
│   │       ├── controller/ # REST controllers
│   │       ├── dto/         # Data Transfer Objects
│   │       ├── exception/  # Error handling
│   │       ├── model/       # JPA entities
│   │       ├── repository/  # Data repositories
│   │       ├── security/    # JWT filter
│   │       ├── service/     # Business logic
│   │       └── util/        # JWT utilities
│   └── pom.xml
│
├── frontend/                # Next.js application
│   ├── app/                # Next.js app directory
│   │   ├── api/            # API route handlers
│   │   ├── cars/           # Car listing page
│   │   └── dashboard/     # Admin dashboard
│   ├── components/        # React components
│   └── lib/               # Utilities
│
└── docker-compose.yml     # Docker setup
```

## 🚀 Quick Start

### Option 1: Docker (Recommended)

```bash
# Start all services
docker-compose up -d --build

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

**Access:**
- Frontend: http://localhost:3000
- Backend API: http://localhost:8080/api
- Database: localhost:5432

### Option 2: Manual Setup

#### Backend Setup

```bash
cd backend

# Update application.properties with your database credentials
# Then run:
mvn clean install
mvn spring-boot:run
```

Backend runs on: **http://localhost:8080**

#### Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

Frontend runs on: **http://localhost:3000**

#### Database Setup

```bash
# Create database
createdb rodsdb

# Or use Docker for PostgreSQL:
docker run -d \
  --name postgres \
  -e POSTGRES_DB=rodsdb \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD= \
  -p 5432:5432 \
  postgres:15
```

## 🔐 Default Credentials

**Admin Account:**
- Email: `admin@rodstcompany.com`
- Password: `admin123`

**Customer Account:**
- Register through the signup page

## 📡 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Cars (Public)
- `GET /api/cars` - Get all cars
- `GET /api/cars/available` - Get available cars
- `GET /api/cars/for-rent` - Get cars for rent
- `GET /api/cars/for-sale` - Get cars for sale
- `GET /api/cars/{id}` - Get car by ID

### Cars (Admin Only)
- `POST /api/cars` - Create new car
- `PUT /api/cars/{id}` - Update car
- `PUT /api/cars/{id}/status` - Update car status
- `DELETE /api/cars/{id}` - Delete car

### Bookings (Authenticated)
- `GET /api/bookings` - Get all bookings (admin) or user's bookings
- `GET /api/bookings/my-bookings` - Get current user's bookings
- `GET /api/bookings/{id}` - Get booking by ID
- `POST /api/bookings` - Create new booking

### Bookings (Admin Only)
- `PUT /api/bookings/{id}/status` - Update booking status
- `DELETE /api/bookings/{id}` - Delete booking

### Purchases (Authenticated)
- `GET /api/purchases/my-purchases` - Get current user's purchases
- `POST /api/purchases` - Create new purchase

### Admin
- `GET /api/admin/stats` - Get dashboard statistics

## 🗄️ Database Schema

### Users Table
- `id` (PK)
- `email` (unique)
- `password` (encrypted)
- `first_name`, `last_name`
- `phone`, `address`, `city`
- `role` (CUSTOMER, ADMIN)

### Cars Table
- `id` (PK)
- `make`, `model`, `year`
- `price`
- `status` (AVAILABLE, RENTED, SOLD)
- `available` (boolean)
- `type` (SEDAN, SUV, HATCHBACK, LUXURY, etc.)
- `for_rent`, `for_sale` (boolean)
- `color`, `fuel_type`, `mileage`
- `description`, `image_url`

### Bookings Table
- `id` (PK)
- `car_id` (FK → cars)
- `user_id` (FK → users)
- `start_date`, `end_date`
- `status` (PENDING, CONFIRMED, ACTIVE, COMPLETED, CANCELLED)
- `total_price`
- `booking_date`
- `notes`

### Purchases Table
- `id` (PK)
- `car_id` (FK → cars)
- `user_id` (FK → users)
- `price`
- `status` (PENDING, COMPLETED, CANCELLED)
- `purchase_date`
- `payment_method`
- `notes`

## 🔧 Environment Variables

### Backend (`application.properties`)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/rodsdb
spring.datasource.username=postgres
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
jwt.secret=404E635266556A586E3272357538782F413F4428472B4B6250645367566B5970
jwt.expiration=86400000
```

### Frontend (`.env.local`)
```env
NEXT_PUBLIC_API_URL=http://localhost:8080/api
```

## 🧪 Testing

### Test Backend API

```bash
# Register user
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "firstName": "Test",
    "lastName": "User"
  }'

# Login
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'

# Get cars (no auth required)
curl http://localhost:8080/api/cars

# Create booking (requires auth token)
curl -X POST http://localhost:8080/api/bookings \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "carId": 1,
    "startDate": "2024-02-01",
    "endDate": "2024-02-05"
  }'
```

## 🐛 Troubleshooting

### Backend Issues

**Port already in use:**
```bash
# Change port in application.properties
server.port=8081
```

**Database connection error:**
- Check PostgreSQL is running
- Verify credentials in `application.properties`
- Ensure database exists: `createdb rodsdb`

**JWT errors:**
- Check `jwt.secret` in `application.properties`
- Ensure token is sent in `Authorization: Bearer <token>` header

### Frontend Issues

**API connection errors:**
- Verify `NEXT_PUBLIC_API_URL` in `.env.local`
- Check CORS configuration in backend
- Ensure backend is running

**Authentication not working:**
- Check browser console for errors
- Verify token is stored in localStorage
- Check token expiration

### Docker Issues

**Container won't start:**
```bash
# Check logs
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres

# Rebuild containers
docker-compose down
docker-compose up -d --build
```

## 📚 Development

### Backend Development

```bash
cd backend
mvn spring-boot:run
```

### Frontend Development

```bash
cd frontend
npm run dev
```

### Database Migrations

The application uses Hibernate's `ddl-auto=update` for automatic schema updates. For production, consider using Flyway or Liquibase.

## 🔒 Security Features

- ✅ JWT token-based authentication
- ✅ Password encryption (BCrypt)
- ✅ Role-based access control (RBAC)
- ✅ CORS configuration
- ✅ Input validation
- ✅ SQL injection protection (JPA)
- ✅ XSS protection

## 📝 API Documentation

### Request/Response Examples

**Register:**
```json
POST /api/auth/register
{
  "email": "user@example.com",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe",
  "phone": "1234567890",
  "address": "123 Main St",
  "city": "New York"
}

Response:
{
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "role": "CUSTOMER",
  "userId": 1
}
```

**Create Booking:**
```json
POST /api/bookings
Headers: Authorization: Bearer <token>
{
  "carId": 1,
  "startDate": "2024-02-01",
  "endDate": "2024-02-05",
  "notes": "Need GPS"
}

Response:
{
  "id": 1,
  "car": { ... },
  "user": { ... },
  "startDate": "2024-02-01",
  "endDate": "2024-02-05",
  "status": "PENDING",
  "totalPrice": 600.0
}
```

## 🚢 Deployment

See [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) for detailed deployment instructions.

### Quick Production Deploy

```bash
# Build backend
cd backend
mvn clean package -DskipTests

# Build frontend
cd frontend
npm run build

# Use docker-compose.prod.yml for production
docker-compose -f docker-compose.prod.yml up -d --build
```

## 📄 License

MIT License

## 👥 Support

For issues or questions:
1. Check the troubleshooting section
2. Review API documentation
3. Check application logs

---

**Built with ❤️ for ROD'S T COMPANY LTD**
