# Database Access Guide - ROD'S Car Company

## 📊 Where Users Are Saved

Users are saved in the **`users`** table in the PostgreSQL database.

**Database Details:**
- **Database Name:** `rodsdb`
- **Table Name:** `users`
- **Host:** `localhost` (or `postgres` from Docker containers)
- **Port:** `5432`
- **Username:** `postgres`
- **Password:** (empty by default)

## 🔍 How to Access the Database

### Option 1: Using Docker (Easiest)

```powershell
# Connect to PostgreSQL container
docker-compose exec postgres psql -U postgres -d rodsdb
```

### Option 2: Using psql (if installed locally)

```powershell
psql -h localhost -U postgres -d rodsdb
```

### Option 3: Using pgAdmin or DBeaver

Connect with:
- **Host:** `localhost`
- **Port:** `5432`
- **Database:** `rodsdb`
- **Username:** `postgres`
- **Password:** (leave empty)

## 📋 Useful SQL Queries

### View All Users
```sql
SELECT * FROM users;
```

### View Users with Formatted Output
```sql
SELECT 
    id,
    email,
    first_name,
    last_name,
    phone,
    address,
    city,
    role
FROM users;
```

### Count Total Users
```sql
SELECT COUNT(*) FROM users;
```

### Find User by Email
```sql
SELECT * FROM users WHERE email = 'your-email@example.com';
```

### View Only Customer Users
```sql
SELECT * FROM users WHERE role = 'CUSTOMER';
```

### View Only Admin Users
```sql
SELECT * FROM users WHERE role = 'ADMIN';
```

### View Recent Users (if you have created_at column)
```sql
SELECT * FROM users ORDER BY id DESC LIMIT 10;
```

## 🗄️ Users Table Structure

The `users` table has these columns:

| Column | Type | Description |
|--------|------|-------------|
| `id` | BIGINT (Primary Key) | Auto-incrementing ID |
| `email` | VARCHAR (Unique) | User's email address |
| `password` | VARCHAR | Encrypted password (BCrypt) |
| `first_name` | VARCHAR | First name |
| `last_name` | VARCHAR | Last name |
| `phone` | VARCHAR | Phone number |
| `address` | VARCHAR | Street address |
| `city` | VARCHAR | City |
| `role` | VARCHAR | Role: 'CUSTOMER' or 'ADMIN' |

## 🔧 Quick Commands

### View All Tables
```sql
\dt
```

### Describe Users Table
```sql
\d users
```

### Exit psql
```sql
\q
```

## 🐛 Troubleshooting Registration Error

If you're getting "Failed to create account", check:

1. **Backend Logs:**
   ```powershell
   docker-compose logs backend
   ```

2. **Check if email already exists:**
   ```sql
   SELECT email FROM users WHERE email = 'your-email@example.com';
   ```

3. **Check database connection:**
   ```powershell
   docker-compose exec postgres pg_isready
   ```

4. **View recent errors:**
   ```powershell
   docker-compose logs backend | Select-String -Pattern "error|exception" -Context 2
   ```

## 📝 Example: View All Users

```sql
-- Connect to database
docker-compose exec postgres psql -U postgres -d rodsdb

-- Then run:
SELECT 
    id,
    email,
    first_name || ' ' || last_name AS full_name,
    role,
    city
FROM users
ORDER BY id;
```

## 🔐 Security Note

**Passwords are encrypted** using BCrypt, so you'll see hashed values like:
```
$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy
```

This is normal and secure - passwords are never stored in plain text!

