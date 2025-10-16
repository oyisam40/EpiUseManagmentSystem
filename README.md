# Employee Hierarchy Management System

A comprehensive employee management system built with Spring Boot 3.x and modern web technologies, featuring role-based access control, organizational hierarchy visualization, Gravatar integration, file upload capabilities, and CRUD operations.

## 🚀 Quick Start

### Prerequisites
- Java 21 or higher
- Maven 3.6+
- Git
- PostgreSQL (for production)

### Development Setup (PostgreSQL Database)

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd employeehierarchy
   ```

2. **Configure PostgreSQL**
   - Install PostgreSQL
   - Create database: `employeehierarchy`
   - Update `application.properties` with your database credentials

3. **Run the application**
   ```bash
   ./mvnw spring-boot:run
   ```

4. **Access the application**
   - Main Application: http://localhost:8087
   - API Documentation: http://localhost:8087/swagger-ui.html
   - Login Page: http://localhost:8087/login.html

### Default Login Credentials

| Role | Username | Password | Access Level |
|------|----------|----------|--------------|
| Admin | `admin@epiuse.com` | `admin123` | Full CRUD, Admin Dashboard, Salary Visibility |
| Manager | `manager@company.com` | `manager123` | Read-only, Manager Dashboard |
| Employee | `employee@company.com` | `employee123` | Read-only, Basic Employee List |

## 🏗️ Architecture

### Backend (Spring Boot 3.x)
- **Framework**: Spring Boot 3.3.2 with Java 21
- **Security**: JWT-based authentication with Spring Security
- **Database**: PostgreSQL (production-ready)
- **API**: RESTful APIs with OpenAPI/Swagger documentation
- **File Upload**: Profile picture upload with file storage service
- **Gravatar Integration**: Automatic avatar generation from email
- **Validation**: Jakarta Bean Validation with custom error handling
- **Build Tool**: Maven

### Frontend
- **Technology**: Vanilla HTML5, CSS3, JavaScript (ES6+)
- **Styling**: Custom CSS with CSS variables for theming
- **API Communication**: Fetch API with JWT authentication
- **Authentication**: JWT token-based with localStorage
- **Responsive**: Mobile-first design with CSS Grid and Flexbox
- **File Upload**: Drag-and-drop profile picture upload
- **Avatar Display**: Gravatar integration with custom image fallback

### Database Schema
- **Users**: Authentication and authorization with role-based access
- **Employees**: Core employee data with hierarchical relationships
- **Profile Pictures**: File upload and storage for custom avatars
- **Hierarchy Management**: Self-referencing employee relationships

## 📋 Features

### Core Functionality
- ✅ **Employee CRUD Operations** - Create, read, update, delete employees
- ✅ **Hierarchical Management** - Manager-employee relationships with cycle detection
- ✅ **Role-Based Access Control** - ADMIN, MANAGER, EMPLOYEE roles
- ✅ **Search & Filtering** - By name, surname, role, and other fields
- ✅ **Pagination** - Server-side pagination for large datasets
- ✅ **Gravatar Integration** - Automatic avatar generation from email
- ✅ **File Upload** - Custom profile picture upload functionality
- ✅ **Avatar Display** - Profile pictures in table and hierarchy views
- ✅ **Salary Management** - Role-based salary visibility and editing

### User Interfaces
- ✅ **Public Index Page** - Employee directory with search and hierarchy view
- ✅ **Admin Dashboard** - Full CRUD operations, analytics, and management
- ✅ **Manager Portal** - Team management and performance tracking
- ✅ **Login System** - Secure JWT-based authentication

### Security & Validation
- ✅ **JWT Authentication** - Stateless token-based security
- ✅ **Role-Based Authorization** - Granular access control
- ✅ **Input Validation** - Server-side validation with custom error messages
- ✅ **CORS Configuration** - Cross-origin resource sharing for development

## 🛠️ API Endpoints

### Authentication
- `POST /api/auth/login` - User login with JWT token response

### Employee Management
- `GET /api/employees` - List employees with pagination and filtering
- `GET /api/employees/{id}` - Get employee by ID
- `GET /api/employees/number/{empNo}` - Get employee by employee number
- `GET /api/employees/search?q={query}` - Search employees by name/surname
- `GET /api/employees/hierarchy` - Get organizational hierarchy tree
- `POST /api/employees` - Create new employee (ADMIN only)
- `PUT /api/employees/{id}` - Update employee (ADMIN only)
- `DELETE /api/employees/{id}` - Delete employee (ADMIN only)

### File Management
- `POST /api/files/upload` - Upload profile picture file
- `GET /api/files/{filename}` - Download uploaded file

### Admin Dashboard
- `GET /api/admin/dashboard` - Get admin dashboard metrics (ADMIN only)

### Manager Portal
- `GET /api/manager/dashboard/{managerId}` - Get manager dashboard (MANAGER only)
- `GET /api/manager/team/{managerId}` - Get manager's direct team (MANAGER only)

## 🔧 Configuration

### Application Properties
```properties
# Server Configuration
server.port=8087

# PostgreSQL Database Configuration
spring.datasource.url=jdbc:postgresql://localhost:8080/employeehierarchy
spring.datasource.driver-class-name=org.postgresql.Driver
spring.datasource.username=postgres
spring.datasource.password=your_password

# JPA Configuration
spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true

# File Upload Configuration
spring.servlet.multipart.max-file-size=10MB
spring.servlet.multipart.max-request-size=10MB
```

### Railway Production Configuration
For Railway deployment, use environment variables:

```properties
# Railway Environment Variables
spring.datasource.url=${DATABASE_URL}
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
spring.profiles.active=prod
jwt.secret=${JWT_SECRET}
```

## 🚀 Deployment

### Docker Deployment
```bash
# Build the application
./mvnw clean package -DskipTests

# Build Docker image
docker build -t employee-hierarchy .

# Run with PostgreSQL
docker-compose up -d
```

### Cloud Deployment
The application includes configuration for deployment on various cloud platforms:

- **Railway**: Optimized for Railway deployment with PostgreSQL
- **Heroku**: Includes `Procfile` for easy deployment
- **Render**: Includes `render.yaml` configuration
- **Fly.io**: Dockerfile included for containerized deployment
- **Docker**: Multi-stage Dockerfile for production deployment

## 🧪 Testing

### Running Tests
```bash
# Run all tests
./mvnw test

# Run with coverage
./mvnw test jacoco:report
```

### API Testing
Use the Swagger UI at http://localhost:8081/swagger-ui.html to test API endpoints interactively.

## 📚 Documentation

- [User Guide](USER_GUIDE.md) - How to use the application
- [Technical Documentation](TECH_DOC.md) - Architecture and design decisions
- [API Documentation](http://localhost:8081/swagger-ui.html) - Interactive API reference

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact: techrecruit@epiuse.com
- Documentation: [Technical Documentation](TECH_DOC.md)

## 🎯 Roadmap

- [ ] Advanced reporting and analytics
- [ ] Employee performance tracking
- [ ] Email notifications
- [ ] Mobile application
- [ ] Advanced search with Elasticsearch
- [ ] Multi-language support
- [ ] Audit logging
- [ ] Bulk operations

---

**Built with ❤️ using Spring Boot 3.x and modern web technologies**

