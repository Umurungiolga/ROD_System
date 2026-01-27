# Rollback Plan - ROD'S Car Company

This document outlines the rollback procedures for the application in case of deployment failures or critical issues.

## Rollback Strategy

### Types of Rollbacks

1. **Application Rollback**: Revert to previous application version
2. **Database Rollback**: Revert database schema changes
3. **Configuration Rollback**: Revert configuration changes
4. **Full System Rollback**: Complete system revert

## Pre-Deployment Checklist

Before deploying, ensure:
- [ ] Previous version is tagged in Git
- [ ] Database backup is created
- [ ] Configuration backups are saved
- [ ] Rollback scripts are tested
- [ ] Rollback team is notified

## Rollback Procedures

### 1. Application Rollback (Docker)

#### Quick Rollback
```bash
# Stop current version
docker-compose down

# Checkout previous version
git checkout <previous-tag>

# Rebuild and start
docker-compose up -d --build
```

#### Using Docker Images
```bash
# Tag previous image
docker tag rods-backend:previous rods-backend:latest

# Update docker-compose.yml to use previous image
# Restart services
docker-compose up -d
```

### 2. Database Rollback

#### Schema Rollback
```bash
# If using Flyway/Liquibase
# Rollback to previous migration
flyway migrate -target=<previous-version>

# Or manually restore schema
psql -U postgres -d rodsdb < previous_schema.sql
```

#### Data Rollback
```bash
# Restore from backup
gunzip < backup_YYYYMMDD_HHMMSS.sql.gz | \
  docker-compose exec -T postgres psql -U postgres -d rodsdb

# Or restore specific tables
pg_restore -U postgres -d rodsdb -t users backup.dump
```

### 3. Configuration Rollback

#### Environment Variables
```bash
# Restore previous .env file
cp .env.backup .env

# Restore application.properties
cp backend/src/main/resources/application.properties.backup \
   backend/src/main/resources/application.properties

# Restart services
docker-compose restart
```

### 4. Full System Rollback

#### Complete Rollback Procedure
```bash
# 1. Stop all services
docker-compose down

# 2. Restore database
gunzip < backup_YYYYMMDD_HHMMSS.sql.gz | \
  docker-compose exec -T postgres psql -U postgres -d rodsdb

# 3. Checkout previous code version
git checkout <previous-tag>

# 4. Restore configuration
cp .env.backup .env

# 5. Rebuild and start
docker-compose up -d --build

# 6. Verify health
curl http://localhost:8080/api/health
curl http://localhost:3000
```

## Rollback Decision Matrix

| Issue Type | Severity | Rollback Action | Timeframe |
|------------|----------|----------------|-----------|
| Complete outage | Critical | Immediate full rollback | < 5 minutes |
| Data corruption | Critical | Immediate DB rollback | < 5 minutes |
| Security breach | Critical | Immediate full rollback | < 5 minutes |
| Performance degradation > 50% | High | Application rollback | < 15 minutes |
| Feature broken | Medium | Application rollback | < 30 minutes |
| Minor bug | Low | Hotfix preferred | < 2 hours |

## Automated Rollback

### Health Check Based Rollback
```yaml
# Kubernetes example
livenessProbe:
  httpGet:
    path: /api/health/liveness
    port: 8080
  failureThreshold: 3
  periodSeconds: 10
  # Auto-restart on failure
```

### CI/CD Rollback Script
```bash
#!/bin/bash
# rollback.sh

PREVIOUS_TAG=$1
if [ -z "$PREVIOUS_TAG" ]; then
  echo "Usage: ./rollback.sh <previous-tag>"
  exit 1
fi

echo "Rolling back to $PREVIOUS_TAG..."

# Stop services
docker-compose down

# Checkout previous version
git checkout $PREVIOUS_TAG

# Rebuild
docker-compose build

# Start services
docker-compose up -d

# Wait for health check
sleep 30

# Verify
if curl -f http://localhost:8080/api/health; then
  echo "Rollback successful!"
else
  echo "Rollback failed! Manual intervention required."
  exit 1
fi
```

## Rollback Testing

### Test Rollback Procedure
1. Deploy test version
2. Create test data
3. Perform rollback
4. Verify data integrity
5. Verify functionality

### Rollback Test Checklist
- [ ] Application starts successfully
- [ ] Database schema is correct
- [ ] Data integrity maintained
- [ ] All endpoints functional
- [ ] Authentication works
- [ ] Frontend connects to backend
- [ ] Health checks pass

## Post-Rollback Actions

### Immediate Actions
1. Verify system is stable
2. Monitor logs for errors
3. Check health endpoints
4. Verify critical functionality
5. Notify stakeholders

### Investigation
1. Root cause analysis
2. Document issues
3. Create fix plan
4. Test fixes in staging
5. Schedule re-deployment

### Communication
- Notify team of rollback
- Update status page
- Document in incident log
- Schedule post-mortem

## Rollback Scenarios

### Scenario 1: Failed Deployment
```bash
# Symptoms: Application won't start
# Action: Immediate rollback

docker-compose down
git checkout <previous-tag>
docker-compose up -d --build
```

### Scenario 2: Database Migration Failure
```bash
# Symptoms: Database errors, schema mismatch
# Action: Database rollback

# Restore database backup
gunzip < backup.sql.gz | docker-compose exec -T postgres psql -U postgres -d rodsdb

# Or rollback migration
flyway migrate -target=<previous-version>
```

### Scenario 3: Performance Degradation
```bash
# Symptoms: Slow responses, high CPU
# Action: Application rollback

docker-compose down
git checkout <previous-tag>
docker-compose up -d --build

# Monitor performance
watch -n 5 'curl -s http://localhost:8080/api/health'
```

### Scenario 4: Security Issue
```bash
# Symptoms: Security vulnerability detected
# Action: Immediate full rollback

# 1. Stop all services
docker-compose down

# 2. Restore previous version
git checkout <previous-tag>

# 3. Restore database
gunzip < backup.sql.gz | docker-compose exec -T postgres psql -U postgres -d rodsdb

# 4. Restart
docker-compose up -d --build

# 5. Verify security
# Run security scan
```

## Rollback Communication Template

```
Subject: Rollback Notification - ROD'S Car Company

A rollback has been initiated due to [REASON].

Details:
- Time: [TIMESTAMP]
- Version: [CURRENT_VERSION] → [PREVIOUS_VERSION]
- Impact: [IMPACT_DESCRIPTION]
- Duration: [ESTIMATED_DURATION]

Status: [IN_PROGRESS/COMPLETED]
Next Steps: [ACTION_ITEMS]

For questions, contact: [CONTACT_INFO]
```

## Prevention

### Pre-Deployment
- Comprehensive testing
- Staging environment validation
- Database migration testing
- Performance testing
- Security scanning

### Deployment
- Blue-green deployment
- Canary releases
- Feature flags
- Gradual rollout

### Monitoring
- Real-time monitoring
- Automated alerts
- Health checks
- Performance metrics

---

**Last Updated:** 2024
**Version:** 1.0

