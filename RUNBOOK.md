# Operations Runbook - ROD'S Car Company

This runbook provides step-by-step instructions for operations team to monitor, maintain, and troubleshoot the application.

## Table of Contents
1. [Application Overview](#application-overview)
2. [Monitoring](#monitoring)
3. [Health Checks](#health-checks)
4. [Common Issues & Troubleshooting](#common-issues--troubleshooting)
5. [Restart Procedures](#restart-procedures)
6. [Backup & Recovery](#backup--recovery)
7. [Scaling](#scaling)
8. [Emergency Contacts](#emergency-contacts)

## Application Overview

### Architecture
- **Frontend**: Next.js application (Port 3000)
- **Backend**: Spring Boot API (Port 8080)
- **Database**: PostgreSQL 15 (Port 5432)
- **Deployment**: Docker Compose

### Services
```
http://localhost:3000  - Frontend
http://localhost:8080   - Backend API
http://localhost:5432  - PostgreSQL Database
```

## Monitoring

### Health Check Endpoints

#### Backend Health Checks
```bash
# Basic health check
curl http://localhost:8080/api/health

# Readiness probe
curl http://localhost:8080/api/health/readiness

# Liveness probe
curl http://localhost:8080/api/health/liveness

# Spring Boot Actuator
curl http://localhost:8080/actuator/health
curl http://localhost:8080/actuator/metrics
curl http://localhost:8080/actuator/info
```

#### Expected Responses
- **Healthy**: `{"status":"UP","timestamp":"...","service":"ROD'S Car Company API"}`
- **Unhealthy**: `{"status":"DOWN","timestamp":"..."}`

### Log Monitoring

#### View Backend Logs
```bash
# Docker Compose
docker-compose logs -f backend

# Or if running directly
tail -f backend/logs/application.log
```

#### View Frontend Logs
```bash
docker-compose logs -f frontend
```

#### View Database Logs
```bash
docker-compose logs -f postgres
```

#### Log Locations
- Backend: `backend/logs/application.log`
- Frontend: Console output (Docker logs)
- Database: Docker logs

### Key Metrics to Monitor

1. **Response Times**
   - API response time < 2 seconds
   - Database query time < 500ms

2. **Error Rates**
   - 4xx errors < 1%
   - 5xx errors < 0.1%

3. **Resource Usage**
   - CPU < 80%
   - Memory < 80%
   - Disk < 80%

4. **Database**
   - Connection pool usage
   - Query performance
   - Replication lag (if applicable)

## Health Checks

### Automated Health Checks

#### Kubernetes (if deployed)
```yaml
livenessProbe:
  httpGet:
    path: /api/health/liveness
    port: 8080
  initialDelaySeconds: 30
  periodSeconds: 10

readinessProbe:
  httpGet:
    path: /api/health/readiness
    port: 8080
  initialDelaySeconds: 10
  periodSeconds: 5
```

#### Docker Compose Health Checks
```yaml
healthcheck:
  test: ["CMD", "curl", "-f", "http://localhost:8080/api/health"]
  interval: 30s
  timeout: 10s
  retries: 3
```

## Common Issues & Troubleshooting

### Issue 1: Backend Won't Start

**Symptoms:**
- Container exits immediately
- Port 8080 not accessible
- Health check fails

**Diagnosis:**
```bash
# Check logs
docker-compose logs backend

# Check if port is in use
netstat -an | grep 8080

# Check database connection
docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT 1;"
```

**Solutions:**
1. Check database is running: `docker-compose ps postgres`
2. Verify environment variables
3. Check Java version (needs Java 17+)
4. Review application.properties

### Issue 2: Database Connection Errors

**Symptoms:**
- "Connection refused" errors
- "Authentication failed" errors
- Timeout errors

**Diagnosis:**
```bash
# Test database connection
docker-compose exec postgres psql -U postgres -d rodsdb

# Check database status
docker-compose ps postgres

# Check database logs
docker-compose logs postgres
```

**Solutions:**
1. Restart database: `docker-compose restart postgres`
2. Verify credentials in environment variables
3. Check network connectivity
4. Verify database exists: `docker-compose exec postgres psql -U postgres -l`

### Issue 3: Frontend Can't Reach Backend

**Symptoms:**
- CORS errors in browser
- Network errors
- API calls failing

**Diagnosis:**
```bash
# Test backend from frontend container
docker-compose exec frontend curl http://backend:8080/api/health

# Check CORS configuration
curl -H "Origin: http://localhost:3000" http://localhost:8080/api/cars
```

**Solutions:**
1. Verify `NEXT_PUBLIC_API_URL` environment variable
2. Check CORS configuration in `WebConfig.java`
3. Verify backend is running
4. Check network connectivity between containers

### Issue 4: High Memory Usage

**Symptoms:**
- Application slow
- Out of memory errors
- Container restarts

**Diagnosis:**
```bash
# Check memory usage
docker stats

# Check JVM memory
curl http://localhost:8080/actuator/metrics/jvm.memory.used
```

**Solutions:**
1. Increase container memory limits
2. Optimize database queries
3. Check for memory leaks
4. Restart services

### Issue 5: Authentication Issues

**Symptoms:**
- JWT token errors
- "Unauthorized" responses
- Login failures

**Diagnosis:**
```bash
# Check JWT secret configuration
# Verify token expiration settings
# Check user database
docker-compose exec postgres psql -U postgres -d rodsdb -c "SELECT email, role FROM users;"
```

**Solutions:**
1. Verify JWT secret in environment variables
2. Check token expiration settings
3. Verify user exists in database
4. Check password encryption

## Restart Procedures

### Restart All Services
```bash
docker-compose restart
```

### Restart Individual Service
```bash
# Backend
docker-compose restart backend

# Frontend
docker-compose restart frontend

# Database (use with caution)
docker-compose restart postgres
```

### Graceful Shutdown
```bash
# Stop services gracefully
docker-compose stop

# Start services
docker-compose start

# Or rebuild and start
docker-compose up -d --build
```

### Zero-Downtime Deployment
```bash
# 1. Build new images
docker-compose build

# 2. Start new containers (with new names)
docker-compose up -d --scale backend=2

# 3. Wait for health checks
sleep 30

# 4. Stop old containers
docker-compose stop backend
docker-compose rm -f backend

# 5. Scale back to 1
docker-compose up -d --scale backend=1
```

## Backup & Recovery

### Database Backup

#### Manual Backup
```bash
# Create backup
docker-compose exec postgres pg_dump -U postgres rodsdb > backup_$(date +%Y%m%d_%H%M%S).sql

# Compress backup
gzip backup_*.sql
```

#### Automated Backup (Cron)
```bash
# Add to crontab
0 2 * * * docker-compose exec -T postgres pg_dump -U postgres rodsdb | gzip > /backups/rodsdb_$(date +\%Y\%m\%d).sql.gz
```

### Database Restore
```bash
# Restore from backup
gunzip < backup_20240101_120000.sql.gz | docker-compose exec -T postgres psql -U postgres -d rodsdb

# Or from uncompressed backup
docker-compose exec -T postgres psql -U postgres -d rodsdb < backup.sql
```

### Backup Retention
- Daily backups: Keep 7 days
- Weekly backups: Keep 4 weeks
- Monthly backups: Keep 12 months

## Scaling

### Horizontal Scaling

#### Scale Backend
```bash
# Scale to 3 backend instances
docker-compose up -d --scale backend=3
```

#### Load Balancer Configuration
```nginx
upstream backend {
    server backend:8080;
    server backend:8080;
    server backend:8080;
}
```

### Vertical Scaling

#### Increase Container Resources
```yaml
# docker-compose.yml
services:
  backend:
    deploy:
      resources:
        limits:
          cpus: '2'
          memory: 2G
        reservations:
          cpus: '1'
          memory: 1G
```

## Emergency Contacts

### On-Call Rotation
- **Primary**: [Contact Info]
- **Secondary**: [Contact Info]
- **Escalation**: [Contact Info]

### Escalation Path
1. Check runbook for solution
2. Contact primary on-call
3. Escalate to secondary if no response in 15 minutes
4. Escalate to management if critical issue

### Critical Issues
- Complete service outage
- Data loss
- Security breach
- Performance degradation > 50%

## Maintenance Windows

### Scheduled Maintenance
- **Time**: Sunday 2:00 AM - 4:00 AM UTC
- **Frequency**: Monthly
- **Notification**: 48 hours in advance

### Maintenance Tasks
1. Database optimization
2. Security updates
3. Dependency updates
4. Log rotation
5. Backup verification

## Performance Tuning

### Database Optimization
```sql
-- Analyze tables
ANALYZE;

-- Check index usage
SELECT * FROM pg_stat_user_indexes;

-- Rebuild indexes if needed
REINDEX DATABASE rodsdb;
```

### Application Tuning
- JVM heap size: `-Xmx2g -Xms1g`
- Connection pool size: 20-50 connections
- Thread pool size: Based on CPU cores

## Security Incidents

### If Security Breach Detected
1. **Immediate**: Isolate affected systems
2. **Document**: Log all activities
3. **Notify**: Security team and management
4. **Investigate**: Root cause analysis
5. **Remediate**: Fix vulnerabilities
6. **Review**: Post-incident review

---

**Last Updated:** 2024
**Version:** 1.0

