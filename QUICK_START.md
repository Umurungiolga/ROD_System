# 🚀 Quick Start Guide - ROD'S Car Company

Get your application running in under 5 minutes!

## Option 1: Docker (Easiest) ⭐

### Windows
```batch
deploy.bat
```

### Linux/Mac
```bash
chmod +x deploy.sh
./deploy.sh
```

### Manual Docker
```bash
docker-compose up -d --build
```

## Option 2: Manual Setup

### 1. Start Backend
```bash
cd backend
mvn clean package
mvn spring-boot:run
```
Backend runs on: http://localhost:8080

### 2. Start Database (if not using Docker)
```bash
# Install PostgreSQL, then:
createdb rodsdb
```

### 3. Start Frontend
```bash
cd frontend
npm install
npm run dev
```
Frontend runs on: http://localhost:3000

## Access the Application

- 🌐 Frontend: http://localhost:3000
- 🔌 Backend API: http://localhost:8080/api
- 🗄️ Database: localhost:5432

## Verify Everything Works

1. Open http://localhost:3000 in your browser
2. Check the cars page - you should see a list of cars
3. Try making a booking
4. Check backend logs: `docker-compose logs backend`

## Troubleshooting

### Port Already in Use
```bash
# Stop and restart
docker-compose down
docker-compose up -d --build
```

### Can't Connect to Backend
```bash
# Check backend is running
docker-compose ps

# View backend logs
docker-compose logs backend
```

### Database Connection Error
```bash
# Restart database
docker-compose restart postgres

# Check logs
docker-compose logs postgres
```

## Next Steps

- 📖 Read [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) for production deployment
- 📚 Check [README.md](./README.md) for full documentation
- 🔧 Customize configuration in `.env` file

---

Need help? Check the logs:
```bash
docker-compose logs -f
```

