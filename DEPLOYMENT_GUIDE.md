# ROD'S Car Company - Deployment Guide

## 🐳 Quick Start with Docker (Recommended)

The easiest way to deploy this application is using Docker Compose:

### Windows
```batch
deploy.bat
```

### Linux/Mac
```bash
chmod +x deploy.sh
./deploy.sh
```

### Manual Docker Deployment
```bash
# Build and start all services
docker-compose up -d --build

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

This will start all three services:
- PostgreSQL database on port 5432
- Spring Boot backend on port 8080
- Next.js frontend on port 3000

---

## 🚀 Quick Start (Local Development)

### Prerequisites
- Java 17+
- Node.js 18+
- PostgreSQL (with no password for postgres user)
- Maven

### Running Locally

1. **Start Backend:**
   ```bash
   cd backend
   mvn spring-boot:run
   ```
   Backend will run on: http://localhost:8080

2. **Start Frontend:**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```
   Frontend will run on: http://localhost:3000

## 🌐 Production Deployment Options

### Option 1: VPS/Cloud Server (Recommended)

#### Requirements
- Ubuntu 20.04+ server
- Docker & Docker Compose
- Domain name
- SSL certificate (Let's Encrypt)

#### Steps

1. **Server Setup:**
   ```bash
   # Update system
   sudo apt update && sudo apt upgrade -y
   
   # Install Docker
   curl -fsSL https://get.docker.com -o get-docker.sh
   sh get-docker.sh
   sudo usermod -aG docker $USER
   
   # Install Docker Compose
   sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
   sudo chmod +x /usr/local/bin/docker-compose
   ```

2. **Deploy Application:**
   ```bash
   # Clone your repository
   git clone <your-repo-url>
   cd ROD\'s
   
   # Build and start services
   docker-compose up -d --build
   ```

3. **Domain Setup:**
   - Point your domain to your server's IP
   - Install Nginx for reverse proxy
   - Set up SSL with Let's Encrypt

### Option 2: Railway (Easiest)

1. **Connect Repository:**
   - Go to [Railway.app](https://railway.app)
   - Connect your GitHub repository
   - Railway will auto-detect your services

2. **Configure Services:**
   - Backend: Set build command `cd backend && mvn clean package -DskipTests`
   - Frontend: Set build command `cd frontend && npm run build`
   - Database: Add PostgreSQL service

3. **Environment Variables:**
   ```
   SPRING_DATASOURCE_URL=jdbc:postgresql://[railway-postgres-url]
   SPRING_DATASOURCE_USERNAME=postgres
   SPRING_DATASOURCE_PASSWORD=[railway-password]
   ```

### Option 3: Vercel + Railway

1. **Backend (Railway):**
   - Deploy backend on Railway
   - Use Railway's PostgreSQL database

2. **Frontend (Vercel):**
   - Connect frontend to Vercel
   - Set environment variable: `NEXT_PUBLIC_API_URL=https://your-railway-backend-url`

## 🔧 Environment Configuration

### Backend (.env)
```properties
SPRING_DATASOURCE_URL=jdbc:postgresql://localhost:5432/rodsdb
SPRING_DATASOURCE_USERNAME=postgres
SPRING_DATASOURCE_PASSWORD=
SPRING_PROFILES_ACTIVE=production
```

### Frontend (.env.local)
```
NEXT_PUBLIC_API_URL=https://your-backend-domain.com/api
```

## 🛡️ Security Considerations

1. **Database Security:**
   - Set strong passwords in production
   - Use environment variables for credentials
   - Enable SSL for database connections

2. **CORS Configuration:**
   - Update CORS origins in controllers for your domain
   - Remove localhost origins in production

3. **SSL/HTTPS:**
   - Always use HTTPS in production
   - Use Let's Encrypt for free SSL certificates

## 📊 Monitoring & Maintenance

1. **Logs:**
   ```bash
   docker-compose logs -f [service-name]
   ```

2. **Database Backup:**
   ```bash
   docker-compose exec postgres pg_dump -U postgres rodsdb > backup.sql
   ```

3. **Updates:**
   ```bash
   docker-compose pull
   docker-compose up -d --build
   ```

## 💰 Cost Estimation

### VPS (DigitalOcean/AWS):
- **Basic**: $5-10/month
- **Standard**: $20-40/month
- **Domain**: $10-15/year

### Railway:
- **Free tier**: $0 (limited usage)
- **Pro**: $20/month

### Vercel:
- **Free tier**: $0 (limited)
- **Pro**: $20/month

## 🆘 Troubleshooting

### Backend Issues:
- Check Java version (needs 17+)
- Verify PostgreSQL is running
- Check application.properties configuration

### Frontend Issues:
- Clear npm cache: `npm cache clean --force`
- Delete node_modules and reinstall
- Check Next.js version compatibility

### Database Issues:
- Ensure PostgreSQL is running
- Check connection credentials
- Verify database exists

## 📞 Support

For deployment issues, check:
1. Server logs: `docker-compose logs`
2. Application logs in respective services
3. Network connectivity between services
4. Environment variable configuration

---

**Ready to deploy? Choose your preferred option and follow the steps!**

