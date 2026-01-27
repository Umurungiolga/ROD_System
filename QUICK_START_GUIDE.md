# 🚀 Quick Start Guide - Run the Application

## Step 1: Start Docker Desktop

**IMPORTANT:** Docker Desktop must be running before starting the application!

1. Open **Docker Desktop** from your Start menu
2. Wait for Docker Desktop to fully start (you'll see a whale icon in your system tray)
3. Make sure it says "Docker Desktop is running" in the status

## Step 2: Start the Application

### Option A: Using PowerShell Script (Easiest)

```powershell
.\start-app.ps1
```

### Option B: Using Docker Compose Directly

```powershell
# Build and start all services
docker-compose up -d --build

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Option C: Using Batch File

```cmd
start-app.bat
```

## Step 3: Access the Application

Once started, open your browser and go to:

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8080/api
- **Health Check:** http://localhost:8080/api/health

## Step 4: Login

**Admin Account:**
- Email: `admin@rodstcompany.com`
- Password: `admin123`

**Customer Account:**
- Register a new account through the signup page

## 📝 Useful Commands

### View Logs
```powershell
# All services
docker-compose logs -f

# Backend only
docker-compose logs -f backend

# Frontend only
docker-compose logs -f frontend

# Database only
docker-compose logs -f postgres
```

### Check Status
```powershell
docker-compose ps
```

### Stop Services
```powershell
docker-compose down
```

### Restart Services
```powershell
docker-compose restart
```

### Rebuild After Code Changes
```powershell
docker-compose up -d --build
```

## ⚠️ Troubleshooting

### Docker Desktop Not Running
**Error:** `error during connect: The system cannot find the file specified`

**Solution:**
1. Start Docker Desktop
2. Wait for it to fully start (check system tray)
3. Try again

### Port Already in Use
**Error:** `port is already allocated`

**Solution:**
```powershell
# Stop all containers
docker-compose down

# Check what's using the port
netstat -ano | findstr :3000
netstat -ano | findstr :8080
netstat -ano | findstr :5432

# Kill the process if needed, then restart
docker-compose up -d --build
```

### Backend Won't Start
**Solution:**
```powershell
# Check backend logs
docker-compose logs backend

# Restart backend
docker-compose restart backend

# Rebuild backend
docker-compose up -d --build backend
```

### Database Connection Error
**Solution:**
```powershell
# Restart database
docker-compose restart postgres

# Check database logs
docker-compose logs postgres

# Verify database is running
docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT 1;"
```

### Frontend Can't Connect to Backend
**Solution:**
1. Verify backend is running: `docker-compose ps`
2. Check backend health: `curl http://localhost:8080/api/health`
3. Check CORS configuration
4. Verify `NEXT_PUBLIC_API_URL` environment variable

## 🎯 First Time Setup

On first run, the application will:
1. Download Docker images (may take 5-10 minutes)
2. Build application containers
3. Create database tables automatically
4. Seed initial data (admin user)

**Expected wait time:** 2-5 minutes for first run

## ✅ Verify Everything Works

1. **Check Health:**
   ```powershell
   curl http://localhost:8080/api/health
   ```

2. **Check Backend API:**
   ```powershell
   curl http://localhost:8080/api/cars
   ```

3. **Open Frontend:**
   - Go to http://localhost:3000
   - You should see the homepage
   - Try logging in with admin credentials

## 📞 Need Help?

- Check logs: `docker-compose logs -f`
- Check status: `docker-compose ps`
- Review documentation: See `README.md` and `RUNBOOK.md`

---

**Ready to start?** Make sure Docker Desktop is running, then run:
```powershell
docker-compose up -d --build
```

