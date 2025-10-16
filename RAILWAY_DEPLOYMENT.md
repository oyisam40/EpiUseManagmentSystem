# Railway Deployment Guide

This guide provides step-by-step instructions for deploying the Employee Hierarchy Management System to Railway.

## 🚀 Prerequisites

- Railway account (sign up at [railway.app](https://railway.app))
- GitHub repository with your code
- Basic understanding of environment variables

## 📋 Step-by-Step Deployment

### 1. Prepare Your Repository

Ensure your repository contains:
- ✅ `pom.xml` (Maven configuration)
- ✅ `Dockerfile` (for containerized deployment)
- ✅ `src/main/resources/application-prod.properties` (production config)
- ✅ `DATABASE_SCHEMA.md` (database setup guide)

### 2. Create Railway Project

1. **Login to Railway**
   - Go to [railway.app](https://railway.app)
   - Sign in with your GitHub account

2. **Create New Project**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository
   - Railway will automatically detect it's a Java/Maven project

### 3. Add PostgreSQL Database

1. **Add Database Service**
   - In your project dashboard, click "New"
   - Select "Database" → "PostgreSQL"
   - Railway will automatically provision a PostgreSQL database

2. **Note Database Credentials**
   - Railway will provide connection details
   - Save these for later use:
     - `DATABASE_URL`
     - `DB_USERNAME`
     - `DB_PASSWORD`

### 4. Configure Environment Variables

1. **Go to Variables Tab**
   - In your project dashboard, click on your service
   - Go to the "Variables" tab

2. **Add Required Variables**
   ```bash
   SPRING_PROFILES_ACTIVE=prod
   JWT_SECRET=your-super-secret-jwt-key-32-chars-minimum
   DATABASE_URL=postgresql://username:password@host:port/railway
   DB_USERNAME=postgres
   DB_PASSWORD=your_password_here
   ```

3. **Generate JWT Secret**
   ```bash
   # Generate a secure JWT secret (32+ characters)
   openssl rand -base64 32
   ```

### 5. Deploy Application

1. **Automatic Deployment**
   - Railway will automatically build and deploy your application
   - Monitor the deployment logs for any issues
   - The build process includes:
     - Maven dependency resolution
     - Java compilation
     - Docker image creation
     - Application startup

2. **Check Deployment Status**
   - Go to the "Deployments" tab
   - Monitor the build and deployment logs
   - Ensure the application starts successfully

### 6. Database Setup

1. **Access Database**
   - Railway provides a database URL
   - Use a PostgreSQL client (pgAdmin, DBeaver, or command line)

2. **Create Database Schema**
   - Use the SQL scripts from `DATABASE_SCHEMA.md`
   - Execute the CREATE TABLE statements
   - Insert sample data if needed

3. **Verify Database Connection**
   - Check that your application can connect to the database
   - Monitor application logs for database connection status

### 7. Configure Custom Domain (Optional)

1. **Add Custom Domain**
   - Go to your service settings
   - Click "Domains"
   - Add your custom domain
   - Configure DNS records as instructed

2. **SSL Certificate**
   - Railway automatically provides SSL certificates
   - Your application will be accessible via HTTPS

## 🔧 Railway-Specific Configuration

### Port Configuration
Railway automatically sets the `PORT` environment variable. Your application should use this:

```java
// In your application.properties
server.port=${PORT:8080}
```

### Database Connection
Railway provides a `DATABASE_URL` environment variable:

```properties
# Railway automatically provides these
spring.datasource.url=${DATABASE_URL}
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
```

### Health Checks
Railway uses health check endpoints to monitor your application:

```properties
# Enable health checks
management.endpoints.web.exposure.include=health,info
management.endpoint.health.show-details=when-authorized
```

## 📊 Monitoring and Logs

### Viewing Logs
1. **Real-time Logs**
   - Go to your service dashboard
   - Click "Logs" tab
   - Monitor application output in real-time

2. **Deployment Logs**
   - Check "Deployments" tab
   - View build and deployment history
   - Debug any deployment issues

### Health Monitoring
- Railway automatically monitors your application health
- Uses `/actuator/health` endpoint
- Automatic restarts on health check failures

## 🔒 Security Configuration

### Environment Variables
Never commit sensitive data to your repository:

```bash
# Secure environment variables
JWT_SECRET=your-secret-key-here
DATABASE_URL=postgresql://...
DB_PASSWORD=secure-password
```

### CORS Configuration
Configure CORS for your domain:

```properties
# In application-prod.properties
cors.allowed-origins=https://yourdomain.railway.app
```

## 🚨 Troubleshooting

### Common Issues

#### Build Failures
```bash
# Check build logs for:
- Maven dependency issues
- Java version compatibility
- Memory constraints
```

#### Database Connection Issues
```bash
# Verify:
- DATABASE_URL is correct
- Database is running
- Network connectivity
- Credentials are valid
```

#### Application Startup Issues
```bash
# Check:
- Port configuration
- Environment variables
- Database connectivity
- JWT secret configuration
```

### Debugging Steps

1. **Check Logs**
   - Review application logs
   - Look for error messages
   - Check database connection status

2. **Verify Environment Variables**
   - Ensure all required variables are set
   - Check variable values are correct
   - Verify JWT secret is properly configured

3. **Test Database Connection**
   - Use Railway's database console
   - Verify tables are created
   - Check data integrity

## 📈 Performance Optimization

### Resource Allocation
Railway automatically allocates resources, but you can optimize:

```bash
# JVM Options for better performance
JAVA_OPTS=-Xmx512m -Xms256m -XX:+UseG1GC
```

### Database Optimization
- Use connection pooling
- Add database indexes
- Monitor query performance
- Optimize database queries

## 🔄 CI/CD with Railway

### Automatic Deployments
Railway automatically deploys when you push to your repository:

1. **Push to Main Branch**
   ```bash
   git add .
   git commit -m "Update application"
   git push origin main
   ```

2. **Railway Auto-Deploy**
   - Railway detects changes
   - Automatically builds new version
   - Deploys to production

### Manual Deployments
You can also trigger manual deployments:

1. **Go to Deployments Tab**
2. **Click "Deploy"**
3. **Select specific commit**
4. **Deploy manually**

## 📞 Support and Resources

### Railway Documentation
- [Railway Docs](https://docs.railway.app)
- [Railway Discord](https://discord.gg/railway)
- [Railway GitHub](https://github.com/railwayapp)

### Application Support
- Check application logs
- Verify environment variables
- Test database connectivity
- Contact: techrecruit@epiuse.com

## ✅ Deployment Checklist

Before going live, ensure:

- [ ] Application builds successfully
- [ ] Database schema is created
- [ ] Environment variables are set
- [ ] Health checks are working
- [ ] Custom domain is configured (if needed)
- [ ] SSL certificate is active
- [ ] Application is accessible
- [ ] All features are working
- [ ] Database contains sample data
- [ ] User authentication is working

## 🎉 Post-Deployment

### Testing Your Deployment
1. **Access Your Application**
   - Use the Railway-provided URL
   - Test all major features
   - Verify user authentication

2. **Database Verification**
   - Check that data persists
   - Test CRUD operations
   - Verify file uploads work

3. **Performance Testing**
   - Test application responsiveness
   - Monitor resource usage
   - Check for any errors

---

**Congratulations! Your Employee Hierarchy Management System is now deployed on Railway! 🚀**

For additional support or questions, refer to the main documentation or contact the development team.
