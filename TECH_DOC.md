# Employee Hierarchy Management System - Technical Documentation

## 📋 Table of Contents
1. [Architecture Overview](#architecture-overview)
2. [Technology Stack](#technology-stack)
3. [Database Design](#database-design)
4. [Security Architecture](#security-architecture)
5. [API Design](#api-design)
6. [Frontend Architecture](#frontend-architecture)
7. [Authentication Flow](#authentication-flow)
8. [Deployment Architecture](#deployment-architecture)
9. [Design Decisions](#design-decisions)
10. [Performance Considerations](#performance-considerations)
11. [Monitoring and Logging](#monitoring-and-logging)

## 🏗️ Architecture Overview

### High-Level Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │   Backend       │    │   Database      │
│   (HTML/CSS/JS) │◄──►│  (Spring Boot)  │◄──►│  (H2/Postgres)  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
    ┌────▼────┐             ┌────▼────┐             ┌────▼────┐
    │ JWT     │             │ Spring  │             │ JPA     │
    │ Auth    │             │ Security│             │ Entities│
    └─────────┘             └─────────┘             └─────────┘
```

### System Components
- **Frontend Layer**: Static HTML/CSS/JavaScript with Fetch API
- **Backend Layer**: Spring Boot 3.x with RESTful APIs
- **Security Layer**: JWT-based authentication with Spring Security
- **Data Layer**: JPA/Hibernate with relational database
- **Documentation Layer**: OpenAPI/Swagger for API documentation

## 🛠️ Technology Stack

### Backend Technologies
| Technology | Version | Purpose |
|------------|---------|---------|
| **Java** | 21 | Programming language |
| **Spring Boot** | 3.3.2 | Application framework |
| **Spring Security** | 6.3.1 | Authentication and authorization |
| **Spring Data JPA** | 3.3.2 | Data persistence |
| **Spring Web** | 6.1.11 | REST API framework |
| **Hibernate** | 6.5.2 | ORM framework |
| **H2 Database** | 2.2.224 | In-memory database (dev) |
| **PostgreSQL** | 42.7.3 | Production database |
| **JWT (jjwt)** | 0.11.5 | Token-based authentication |
| **Springdoc OpenAPI** | 2.5.0 | API documentation |
| **Maven** | 3.6+ | Build and dependency management |

### Frontend Technologies
| Technology | Purpose |
|------------|---------|
| **HTML5** | Semantic markup structure |
| **CSS3** | Styling with CSS variables and modern features |
| **JavaScript ES6+** | Client-side logic and API communication |
| **Fetch API** | HTTP client for REST API calls |
| **CSS Grid & Flexbox** | Responsive layout system |
| **Gravatar** | Avatar generation from email addresses |

### Development Tools
- **IntelliJ IDEA** - Primary IDE
- **Maven Wrapper** - Consistent build environment
- **Git** - Version control
- **Docker** - Containerization for deployment

## 🗄️ Database Design

### Entity Relationship Diagram
```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│    Users    │    │  Employees  │    │ChangeRequests│
│             │    │             │    │             │
│ id (PK)     │    │ id (PK)     │    │ id (PK)     │
│ username    │    │ emp_number  │    │ employee_id │
│ password    │    │ name        │    │ manager_id  │
│             │    │ surname     │    │ type        │
└─────────────┘    │ email       │    │ status      │
       │           │ role        │    │ created_at  │
       │           │ salary      │    │             │
       │           │ birth_date  │    └─────────────┘
       │           │ manager_id  │           │
       │           │ created_at  │           │
       │           │ updated_at  │           │
       │           │             │           │
       │           └─────────────┘           │
       │                  │                  │
       │                  │                  │
┌──────▼──────┐           │                  │
│ UserRoles   │           │                  │
│             │           │                  │
│ user_id (FK)│           │                  │
│ role        │           │                  │
└─────────────┘           │                  │
                          │                  │
                          │                  │
                    ┌─────▼─────┐           │
                    │Employees  │           │
                    │(Self-ref) │◄──────────┘
                    │manager_id │
                    │(FK to id) │
                    └───────────┘
```

### Entity Details

#### User Entity
```java
@Entity
@Table(name = "users")
public class User {
    @Id @GeneratedValue
    private Long id;
    
    @Column(unique = true, nullable = false)
    private String username; // Email format
    
    @Column(nullable = false)
    private String password; // BCrypt hashed
    
    @ElementCollection(fetch = FetchType.EAGER)
    @Enumerated(EnumType.STRING)
    private Set<UserRole> roles;
}
```

#### Employee Entity
```java
@Entity
@Table(name = "employees")
public class Employee {
    @Id @GeneratedValue
    private Long id;
    
    @Column(unique = true, nullable = false)
    private String employeeNumber;
    
    private String name, surname, role, email;
    private BigDecimal salary;
    private LocalDate birthDate;
    
    @ManyToOne(fetch = FetchType.LAZY)
    private Employee manager; // Self-referencing
    
    @OneToMany(mappedBy = "manager")
    private List<Employee> subordinates;
    
    private LocalDateTime createdAt, updatedAt;
}
```

### Database Configuration

#### Development (H2)
```properties
spring.datasource.url=jdbc:h2:mem:employeedb
spring.jpa.hibernate.ddl-auto=create-drop
spring.h2.console.enabled=true
```

#### Production (PostgreSQL)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/employeehierarchy
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false
```

## 🔒 Security Architecture

### Authentication Flow
```
1. User Login Request
   ↓
2. Username/Password Validation
   ↓
3. JWT Token Generation
   ↓
4. Token Returned to Client
   ↓
5. Token Stored in localStorage
   ↓
6. Token Included in API Requests
   ↓
7. Server Validates Token
   ↓
8. Request Processed
```

### JWT Token Structure
```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "sub": "admin@company.com",
    "roles": ["ROLE_ADMIN", "ROLE_MANAGER"],
    "iat": 1640995200,
    "exp": 1641081600
  },
  "signature": "HMACSHA256(base64UrlEncode(header) + '.' + base64UrlEncode(payload), secret)"
}
```

### Role-Based Access Control (RBAC)
| Role | Permissions |
|------|-------------|
| **ROLE_ADMIN** | Full CRUD operations, admin dashboard, salary visibility |
| **ROLE_MANAGER** | Read employee data, manager dashboard, team management |
| **ROLE_EMPLOYEE** | Read-only access to employee directory |

### Security Configuration
```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {
    
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) {
        return http
            .csrf(AbstractHttpConfigurer::disable)
            .sessionManagement(sm -> sm.sessionCreationPolicy(STATELESS))
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**", "/swagger-ui/**").permitAll()
                .requestMatchers("/api/admin/**").hasRole("ADMIN")
                .requestMatchers("/api/manager/**").hasRole("MANAGER")
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class)
            .build();
    }
}
```

## 🌐 API Design

### RESTful API Principles
- **Resource-based URLs**: `/api/employees`, `/api/employees/{id}`
- **HTTP Methods**: GET, POST, PUT, DELETE for different operations
- **Status Codes**: Proper HTTP status codes for different scenarios
- **Content Negotiation**: JSON format for all API responses
- **Error Handling**: Consistent error response format

### API Endpoints Structure
```
/api/auth/*
├── POST /login              # User authentication

/api/employees/*
├── GET /                    # List employees (paginated)
├── GET /{id}                # Get employee by ID
├── GET /number/{empNo}      # Get employee by number
├── GET /search?q={query}    # Search employees
├── GET /hierarchy           # Get organization hierarchy
├── POST /                   # Create employee (ADMIN)
├── PUT /{id}                # Update employee (ADMIN)
└── DELETE /{id}             # Delete employee (ADMIN)

/api/admin/*
├── GET /dashboard           # Admin dashboard metrics

/api/manager/*
├── GET /dashboard/{id}      # Manager dashboard
└── GET /team/{id}           # Manager's team
```

### Response Formats

#### Success Response
```json
{
  "content": [...],
  "pageable": {
    "pageNumber": 0,
    "pageSize": 20,
    "sort": { "sorted": true, "unsorted": false }
  },
  "totalElements": 47,
  "totalPages": 3,
  "last": false,
  "first": true
}
```

#### Error Response
```json
{
  "timestamp": "2024-01-15T10:30:00Z",
  "status": 400,
  "error": "Bad Request",
  "message": "Employee cannot be their own manager",
  "path": "/api/employees/123"
}
```

## 🎨 Frontend Architecture

### Component Structure
```
src/main/resources/static/
├── index.html              # Public employee directory
├── login.html              # Authentication page
├── admin.html              # Admin dashboard
├── manager.html            # Manager portal
├── styles.css              # Global styles with CSS variables
├── login.css               # Login page specific styles
├── admin.css               # Admin page specific styles
├── app.js                  # Shared JavaScript functionality
├── admin.js                # Admin-specific functionality
├── manager.js              # Manager-specific functionality
└── img/
    └── EPIUSE.png          # Company logo
```

### CSS Architecture
```css
:root {
  /* Color Variables */
  --primary-color: #022847;
  --secondary-color: #0d4f7c;
  --accent-color: #007acc;
  
  /* Spacing Variables */
  --spacing-xs: 0.25rem;
  --spacing-sm: 0.5rem;
  --spacing-md: 1rem;
  --spacing-lg: 1.5rem;
  
  /* Typography Variables */
  --font-family: 'Segoe UI', system-ui, sans-serif;
  --font-size-sm: 0.875rem;
  --font-size-base: 1rem;
  --font-size-lg: 1.125rem;
}
```

### JavaScript Architecture
```javascript
// Global Authentication State
window.authState = {
  isChecking: false,
  isLoggedIn: false,
  currentUser: null,
  redirectInProgress: false
};

// API Client with JWT
async function apiFetch(url, options = {}) {
  const headers = options.headers || {};
  if (auth.token) {
    headers['Authorization'] = `Bearer ${auth.token}`;
  }
  return fetch(url, { ...options, headers });
}

// Role-based UI Control
function isAdmin() {
  return auth.roles?.includes('ROLE_ADMIN');
}
```

## 🔄 Authentication Flow

### Detailed Authentication Process
1. **Login Request**
   ```javascript
   POST /api/auth/login
   {
     "username": "admin@company.com",
     "password": "admin123"
   }
   ```

2. **Server Validation**
   ```java
   @PostMapping("/login")
   public ResponseEntity<AuthResponse> login(@Valid @RequestBody AuthRequest request) {
       Authentication auth = authManager.authenticate(
           new UsernamePasswordAuthenticationToken(request.username(), request.password())
       );
       
       String token = jwtService.generateToken(auth.getName());
       return ResponseEntity.ok(new AuthResponse(token, username, roles));
   }
   ```

3. **Token Storage**
   ```javascript
   localStorage.setItem('jwt', data.token);
   localStorage.setItem('username', data.username);
   localStorage.setItem('roles', JSON.stringify(data.roles));
   ```

4. **Request Authorization**
   ```javascript
   headers['Authorization'] = `Bearer ${token}`;
   ```

5. **Token Validation**
   ```java
   @Component
   public class JwtAuthenticationFilter extends OncePerRequestFilter {
       @Override
       protected void doFilterInternal(HttpServletRequest request, 
                                     HttpServletResponse response, 
                                     FilterChain filterChain) {
           String token = extractToken(request);
           if (token != null && jwtService.isTokenValid(token)) {
               Authentication auth = jwtService.getAuthentication(token);
               SecurityContextHolder.getContext().setAuthentication(auth);
           }
           filterChain.doFilter(request, response);
       }
   }
   ```

## 🚀 Deployment Architecture

### Development Environment
```
Developer Machine
├── Java 21
├── Maven 3.6+
├── PostgreSQL Database
├── IDE (IntelliJ IDEA)
└── Local Application
    ├── Spring Boot (Port 8087)
    ├── PostgreSQL Database
    ├── File Upload Service
    └── Static Frontend Files
```

### Production Environment
```
Cloud Platform (Railway/Heroku/Render)
├── Java 21 Runtime
├── Spring Boot Application
├── PostgreSQL Database
├── File Storage Service
├── Environment Variables
│   ├── DATABASE_URL
│   ├── JWT_SECRET
│   ├── SPRING_PROFILES_ACTIVE=prod
│   └── PORT (Railway managed)
└── Load Balancer (if needed)
```

### Docker Configuration
```dockerfile
FROM openjdk:21-jdk-slim
WORKDIR /app
COPY target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]
```

### Environment Variables
```bash
# Database
DATABASE_URL=jdbc:postgresql://localhost:5432/employeehierarchy
DB_USERNAME=username
DB_PASSWORD=password

# Security
JWT_SECRET=your-secret-key-here

# Application
SPRING_PROFILES_ACTIVE=prod
SERVER_PORT=8081
```

## 🎯 Design Decisions

### Why Spring Boot 3.x?
- **Latest Features**: Java 21 support, virtual threads, improved performance
- **Ecosystem**: Rich ecosystem with Spring Security, Data JPA, Web
- **Developer Experience**: Auto-configuration, embedded server, dev tools
- **Production Ready**: Monitoring, metrics, health checks

### Why JWT Authentication?
- **Stateless**: No server-side session storage required
- **Scalable**: Works well with load balancers and microservices
- **Secure**: Cryptographically signed tokens
- **Flexible**: Can include custom claims and roles

### Why H2 for Development?
- **Zero Configuration**: No database setup required
- **Fast Startup**: In-memory database for quick development
- **SQL Compatibility**: Similar to PostgreSQL for production
- **Console Access**: Built-in web console for debugging

### Why Vanilla JavaScript?
- **No Build Process**: Direct browser execution
- **Lightweight**: No framework overhead
- **Simple Deployment**: Static files only
- **Learning Friendly**: Easy to understand and modify

### Why CSS Variables?
- **Theme Support**: Easy dark/light mode switching
- **Consistency**: Centralized color and spacing values
- **Maintainability**: Single source of truth for design tokens
- **Browser Support**: Widely supported modern CSS feature

## ⚡ Performance Considerations

### Backend Optimization
- **Database Indexing**: Indexes on frequently queried fields
- **Pagination**: Server-side pagination to limit data transfer
- **Lazy Loading**: JPA lazy loading for related entities
- **Connection Pooling**: HikariCP for database connection management
- **Caching**: Spring Cache for frequently accessed data

### Frontend Optimization
- **Minimal JavaScript**: No heavy frameworks or libraries
- **CSS Optimization**: Efficient selectors and minimal CSS
- **Image Optimization**: Gravatar for consistent avatar loading
- **Local Storage**: Efficient client-side data persistence
- **Debounced Search**: Reduced API calls during typing

### Database Optimization
```sql
-- Indexes for common queries
CREATE INDEX idx_employees_name ON employees(name);
CREATE INDEX idx_employees_role ON employees(role);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_users_username ON users(username);
```

## 📊 Monitoring and Logging

### Application Logging
```java
@Slf4j
@RestController
public class EmployeeController {
    
    @GetMapping("/employees")
    public ResponseEntity<Page<EmployeeDTO>> getEmployees() {
        log.info("Fetching employees with pagination");
        // Implementation
    }
}
```

### Health Checks
```java
@Component
public class CustomHealthIndicator implements HealthIndicator {
    
    @Override
    public Health health() {
        // Custom health check logic
        return Health.up()
            .withDetail("database", "connected")
            .withDetail("employees", employeeCount)
            .build();
    }
}
```

### Metrics Collection
- **Spring Boot Actuator**: Built-in metrics and health endpoints
- **JVM Metrics**: Memory usage, garbage collection
- **Database Metrics**: Connection pool, query performance
- **Custom Metrics**: Business-specific metrics

### Error Handling
```java
@RestControllerAdvice
public class GlobalExceptionHandler {
    
    @ExceptionHandler(EmployeeNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleEmployeeNotFound(EmployeeNotFoundException ex) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
            .body(new ErrorResponse("Employee not found", ex.getMessage()));
    }
}
```

## 🔧 Development Guidelines

### Code Style
- **Java**: Follow Oracle Java Code Conventions
- **JavaScript**: ES6+ features, async/await over promises
- **CSS**: BEM methodology for class naming
- **Naming**: Descriptive variable and method names

### Testing Strategy
- **Unit Tests**: Service layer and utility classes
- **Integration Tests**: Repository and controller layers
- **API Tests**: End-to-end API testing with TestRestTemplate
- **Frontend Tests**: Manual testing with different user roles

### Git Workflow
- **Main Branch**: Production-ready code
- **Feature Branches**: New features and bug fixes
- **Commit Messages**: Conventional commit format
- **Pull Requests**: Code review required for main branch

---

**This technical documentation provides a comprehensive overview of the Employee Hierarchy Management System architecture, design decisions, and implementation details. For additional information, refer to the source code and API documentation.**

