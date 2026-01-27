# Authentication Troubleshooting Guide

## 🔍 Common Authentication Issues

### 1. Registration Fails

**Symptoms:**
- "Failed to create account" error
- Form submits but shows error

**Check:**
1. **Backend is running:**
   ```powershell
   docker-compose ps
   ```
   Should show `rods-backend-1` as "Up"

2. **Check backend logs:**
   ```powershell
   docker-compose logs backend --tail=50
   ```
   Look for error messages

3. **Test API directly:**
   ```powershell
   .\test-auth.ps1
   ```

4. **Check if email already exists:**
   ```powershell
   docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT email FROM users WHERE email = 'your-email@example.com';"
   ```

**Common Causes:**
- Email already exists in database
- Backend not running
- Database connection issue
- Validation error (missing required fields)

### 2. Login Fails

**Symptoms:**
- "Invalid email or password" error
- Cannot login with correct credentials

**Check:**
1. **Verify user exists:**
   ```powershell
   docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT email, role FROM users;"
   ```

2. **Test with admin credentials:**
   - Email: `admin@rodstcompany.com`
   - Password: `admin123`

3. **Check password encoding:**
   - Passwords are BCrypt hashed
   - Cannot view plain text passwords

4. **Test API directly:**
   ```powershell
   curl -X POST http://localhost:8080/api/auth/login -H "Content-Type: application/json" -d "{\"email\":\"admin@rodstcompany.com\",\"password\":\"admin123\"}"
   ```

### 3. Backend Connection Issues

**Check:**
1. **Backend is accessible:**
   ```powershell
   curl http://localhost:8080/api/cars
   ```
   Should return JSON array

2. **Check backend logs:**
   ```powershell
   docker-compose logs backend
   ```

3. **Restart backend:**
   ```powershell
   docker-compose restart backend
   ```

### 4. Database Issues

**Check:**
1. **Database is running:**
   ```powershell
   docker-compose ps postgres
   ```

2. **Test database connection:**
   ```powershell
   docker-compose exec postgres pg_isready
   ```

3. **View users table:**
   ```powershell
   docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT * FROM users;"
   ```

## 🛠️ Quick Fixes

### Restart All Services
```powershell
docker-compose restart
```

### Rebuild and Restart
```powershell
docker-compose up -d --build
```

### View All Logs
```powershell
docker-compose logs -f
```

### Check Specific Service
```powershell
docker-compose logs backend
docker-compose logs frontend
docker-compose logs postgres
```

## 📊 Test Authentication

Run the test script:
```powershell
.\test-auth.ps1
```

Or test manually:
```powershell
# Test Registration
$body = @{
    email = "test@example.com"
    password = "test123"
    firstName = "Test"
    lastName = "User"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/auth/register" -Method POST -ContentType "application/json" -Body $body
```

## 🔐 Default Admin Credentials

- **Email:** `admin@rodstcompany.com`
- **Password:** `admin123`

These are created automatically when the backend starts.

## 📝 Check Error Details

1. **Browser Console (F12):**
   - Open Developer Tools
   - Check Console tab for errors
   - Check Network tab for API responses

2. **Backend Logs:**
   ```powershell
   docker-compose logs backend --tail=100
   ```

3. **Database:**
   ```powershell
   docker-compose exec postgres psql -U postgres -d rodsdb
   ```

## ✅ Verification Steps

1. ✅ Backend is running on port 8080
2. ✅ Frontend is running on port 3000
3. ✅ Database is running on port 5432
4. ✅ Admin user exists in database
5. ✅ API endpoints are accessible
6. ✅ CORS is properly configured

