# Deployment Guide

This guide covers various deployment options for the Employee Hierarchy Management System, with a focus on Railway deployment.

## 🚀 Deployment Options

### 1. Railway Deployment (Recommended)

#### Prerequisites
- Railway account
- GitHub repository
- PostgreSQL database

#### Steps
1. **Connect Repository**
   - Go to [Railway](https://railway.app)
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository

2. **Add PostgreSQL Database**
   - Click "New" → "Database" → "PostgreSQL"
   - Railway will automatically configure the connection
   - Note the connection details provided

3. **Configure Environment Variables**
   ```bash
   SPRING_PROFILES_ACTIVE=prod
   JWT_SECRET=your-super-secret-jwt-key-32-chars-minimum
   DATABASE_URL=postgresql://username:password@host:port/railway
   ```

4. **Deploy**
   - Railway automatically builds and deploys from your repository
   - Your app will be available at the provided URL
   - Check the deployment logs for any issues

5. **Database Setup**
   - Use the provided `DATABASE_SCHEMA.md` to create tables
   - Run the SQL scripts in your PostgreSQL database
   - Insert sample data as needed

#### Railway-Specific Configuration
- **Port**: Railway automatically sets the `PORT` environment variable
- **Database**: PostgreSQL is automatically configured
- **Build**: Maven build is handled automatically
- **Health Checks**: Application health is monitored automatically

### 2. Heroku Deployment

#### Prerequisites
- Heroku CLI installed
- Git repository
- Heroku account

#### Steps
1. **Login to Heroku**
   ```bash
   heroku login
   ```

2. **Create Heroku App**
   ```bash
   heroku create your-app-name
   ```

3. **Add PostgreSQL Database**
   ```bash
   heroku addons:create heroku-postgresql:mini
   ```

4. **Set Environment Variables**
   ```bash
   heroku config:set JWT_SECRET=your-super-secret-jwt-key
   heroku config:set SPRING_PROFILES_ACTIVE=prod
   ```

5. **Deploy**
   ```bash
   git push heroku main
   ```

6. **Open Application**
   ```bash
   heroku open
   ```

### 2. Railway Deployment

#### Prerequisites
- Railway account
- GitHub repository

#### Steps
1. **Connect Repository**
   - Go to [Railway](https://railway.app)
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository

2. **Add PostgreSQL Database**
   - Click "New" → "Database" → "PostgreSQL"
   - Railway will automatically configure the connection

3. **Configure Environment Variables**
   ```bash
   JWT_SECRET=your-super-secret-jwt-key
   SPRING_PROFILES_ACTIVE=prod
   ```

4. **Deploy**
   - Railway automatically builds and deploys from your repository
   - Your app will be available at the provided URL

### 3. Render Deployment

#### Prerequisites
- Render account
- GitHub repository

#### Steps
1. **Create New Web Service**
   - Go to [Render](https://render.com)
   - Click "New" → "Web Service"
   - Connect your GitHub repository

2. **Configure Build Settings**
   ```bash
   Build Command: ./mvnw clean package -DskipTests
   Start Command: java -Dserver.port=$PORT -Dspring.profiles.active=prod -jar target/*.jar
   ```

3. **Add Environment Variables**
   ```bash
   SPRING_PROFILES_ACTIVE=prod
   JWT_SECRET=your-super-secret-jwt-key
   ```

4. **Create PostgreSQL Database**
   - Click "New" → "PostgreSQL"
   - Render will automatically configure the connection

5. **Deploy**
   - Click "Create Web Service"
   - Render will build and deploy your application

### 4. Fly.io Deployment

#### Prerequisites
- Fly.io CLI installed
- Fly.io account

#### Steps
1. **Login to Fly.io**
   ```bash
   fly auth login
   ```

2. **Initialize Fly.io App**
   ```bash
   fly launch
   ```

3. **Create PostgreSQL Database**
   ```bash
   fly postgres create --name employee-hierarchy-db
   ```

4. **Set Environment Variables**
   ```bash
   fly secrets set JWT_SECRET=your-super-secret-jwt-key
   fly secrets set SPRING_PROFILES_ACTIVE=prod
   ```

5. **Deploy**
   ```bash
   fly deploy
   ```

6. **Open Application**
   ```bash
   fly open
   ```

### 5. Docker Deployment

#### Local Docker Deployment
1. **Build and Run with Docker Compose**
   ```bash
   docker-compose up --build
   ```

2. **Access Application**
   - Application: http://localhost:8081
   - PgAdmin: http://localhost:5050 (if enabled)

#### Production Docker Deployment
1. **Build Docker Image**
   ```bash
   docker build -t employee-hierarchy .
   ```

2. **Run with Environment Variables**
   ```bash
   docker run -p 8081:8081 \
     -e SPRING_DATASOURCE_URL=jdbc:postgresql://your-db:5432/employeehierarchy \
     -e SPRING_DATASOURCE_USERNAME=username \
     -e SPRING_DATASOURCE_PASSWORD=password \
     -e JWT_SECRET=your-secret-key \
     employee-hierarchy
   ```

## 🔧 Environment Variables

### Required Variables
| Variable | Description | Example |
|----------|-------------|---------|
| `SPRING_PROFILES_ACTIVE` | Active Spring profile | `prod` |
| `JWT_SECRET` | JWT signing secret | `your-super-secret-key` |
| `DATABASE_URL` | Database connection URL | `jdbc:postgresql://...` |
| `DB_USERNAME` | Database username | `postgres` |
| `DB_PASSWORD` | Database password | `password` |

### Optional Variables
| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | `8081` |
| `CORS_ALLOWED_ORIGINS` | CORS allowed origins | `*` |
| `SPRING_JPA_HIBERNATE_DDL_AUTO` | Hibernate DDL mode | `validate` |

## 🗄️ Database Setup

### PostgreSQL Production Setup
1. **Create Database**
   ```sql
   CREATE DATABASE employeehierarchy;
   CREATE USER app_user WITH PASSWORD 'secure_password';
   GRANT ALL PRIVILEGES ON DATABASE employeehierarchy TO app_user;
   ```

2. **Configure Connection**
   ```properties
   spring.datasource.url=jdbc:postgresql://your-host:5432/employeehierarchy
   spring.datasource.username=app_user
   spring.datasource.password=secure_password
   ```

### Database Migration
The application uses Hibernate DDL auto-mode:
- **Development**: `create-drop` (recreates schema on startup)
- **Production**: `validate` (validates existing schema)

For production, you may want to use Flyway or Liquibase for database migrations.

## 🔒 Security Considerations

### JWT Secret
- Use a strong, random JWT secret in production
- Generate using: `openssl rand -base64 32`
- Never commit secrets to version control

### Database Security
- Use strong database passwords
- Enable SSL connections
- Restrict database access to application servers only

### HTTPS
- Always use HTTPS in production
- Configure SSL certificates
- Redirect HTTP to HTTPS

### CORS Configuration
```properties
# Restrict CORS to your domain
cors.allowed-origins=https://yourdomain.com,https://www.yourdomain.com
```

## 📊 Monitoring and Health Checks

### Health Check Endpoint
The application provides health check endpoints:
- `/actuator/health` - Application health status
- `/actuator/info` - Application information
- `/actuator/metrics` - Application metrics

### Monitoring Setup
1. **Enable Actuator Endpoints**
   ```properties
   management.endpoints.web.exposure.include=health,info,metrics
   ```

2. **Configure Health Checks**
   - Most platforms automatically use `/actuator/health`
   - Configure custom health checks if needed

## 🚨 Troubleshooting

### Common Issues

#### Application Won't Start
- Check environment variables are set correctly
- Verify database connectivity
- Check application logs for errors

#### Database Connection Issues
- Verify database URL format
- Check username/password credentials
- Ensure database is running and accessible

#### JWT Authentication Issues
- Verify JWT_SECRET is set
- Check token expiration settings
- Ensure proper CORS configuration

#### Memory Issues
- Increase JVM heap size: `-Xmx512m`
- Monitor memory usage with metrics
- Consider upgrading to higher memory tier

### Logging
Enable debug logging for troubleshooting:
```properties
logging.level.com.epiuse.employeehierarchy=DEBUG
logging.level.org.springframework.security=DEBUG
```

## 📈 Performance Optimization

### JVM Tuning
```bash
# Production JVM options
java -Xmx512m -Xms256m \
     -XX:+UseG1GC \
     -XX:+UseStringDeduplication \
     -jar app.jar
```

### Database Optimization
- Use connection pooling
- Add database indexes
- Monitor query performance
- Use read replicas for scaling

### Application Optimization
- Enable Spring Boot actuator metrics
- Monitor response times
- Use CDN for static assets
- Implement caching where appropriate

## 🔄 CI/CD Pipeline

### GitHub Actions Example
```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Heroku
        uses: akhileshns/heroku-deploy@v3.12.12
        with:
          heroku_api_key: ${{secrets.HEROKU_API_KEY}}
          heroku_app_name: "your-app-name"
          heroku_email: "your-email@example.com"
```

## 📞 Support

For deployment issues:
- Check application logs
- Verify environment variables
- Test database connectivity
- Contact support: techrecruit@epiuse.com

---

**Happy Deploying! 🚀**

