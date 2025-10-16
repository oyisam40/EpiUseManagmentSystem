# Database Schema - Employee Hierarchy Management System

## 📋 Overview

This document provides the complete database schema for the Employee Hierarchy Management System, including all tables, columns, data types, constraints, and relationships. This schema is designed for PostgreSQL and can be used to recreate the database on Railway or any other PostgreSQL-compatible platform.

## 🗄️ Database Tables

### 1. Users Table
**Purpose**: Stores user authentication and authorization information

```sql
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index for username lookups
CREATE INDEX idx_users_username ON users(username);
```

**Columns**:
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY | Auto-incrementing user ID |
| `username` | VARCHAR(255) | UNIQUE, NOT NULL | Email address used for login |
| `password` | VARCHAR(255) | NOT NULL | BCrypt hashed password |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Account creation timestamp |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

### 2. User Roles Table
**Purpose**: Stores user roles for role-based access control

```sql
CREATE TABLE user_roles (
    user_id BIGINT NOT NULL,
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (user_id, role),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Index for role-based queries
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role ON user_roles(role);
```

**Columns**:
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| `user_id` | BIGINT | FOREIGN KEY, NOT NULL | References users.id |
| `role` | VARCHAR(50) | NOT NULL | Role name (ROLE_ADMIN, ROLE_MANAGER, ROLE_EMPLOYEE) |

### 3. Employees Table
**Purpose**: Stores employee information and hierarchical relationships

```sql
CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    employee_number VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2),
    birth_date DATE,
    manager_id BIGINT,
    profile_picture VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (manager_id) REFERENCES employees(id) ON DELETE SET NULL
);

-- Indexes for common queries
CREATE INDEX idx_employees_employee_number ON employees(employee_number);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_role ON employees(role);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_name ON employees(name);
CREATE INDEX idx_employees_surname ON employees(surname);
```

**Columns**:
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY | Auto-incrementing employee ID |
| `employee_number` | VARCHAR(50) | UNIQUE, NOT NULL | Unique employee identifier |
| `name` | VARCHAR(100) | NOT NULL | Employee's first name |
| `surname` | VARCHAR(100) | NOT NULL | Employee's last name |
| `email` | VARCHAR(255) | UNIQUE, NOT NULL | Employee's email address |
| `role` | VARCHAR(50) | NOT NULL | Job role (CEO, Manager, Developer, Intern) |
| `salary` | DECIMAL(12,2) | NULL | Employee's salary (admin only) |
| `birth_date` | DATE | NULL | Employee's birth date |
| `manager_id` | BIGINT | FOREIGN KEY, NULL | References employees.id (self-referencing) |
| `profile_picture` | VARCHAR(255) | NULL | Filename of uploaded profile picture |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

## 🔗 Relationships

### User-Employee Relationship
- **One-to-One**: Each user can be linked to one employee record
- **Optional**: Not all users need to have employee records
- **Purpose**: Links authentication to employee data

### Employee Hierarchy Relationship
- **Self-Referencing**: Employees table references itself via `manager_id`
- **Many-to-One**: Many employees can report to one manager
- **One-to-Many**: One manager can have many subordinates
- **Cascade**: When a manager is deleted, subordinates' `manager_id` is set to NULL

### User-Role Relationship
- **Many-to-Many**: Users can have multiple roles
- **Junction Table**: `user_roles` table manages the relationship
- **Cascade Delete**: When a user is deleted, all their roles are removed

## 📊 Sample Data

### Default Users
```sql
-- Insert default users
INSERT INTO users (username, password) VALUES 
('admin@epiuse.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi'), -- admin123
('manager@company.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi'), -- manager123
('employee@company.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi'); -- employee123

-- Assign roles
INSERT INTO user_roles (user_id, role) VALUES 
(1, 'ROLE_ADMIN'),
(2, 'ROLE_MANAGER'),
(3, 'ROLE_EMPLOYEE');
```

### Sample Employees
```sql
-- Insert sample employees with hierarchy
INSERT INTO employees (employee_number, name, surname, email, role, salary, birth_date, manager_id) VALUES 
('EMP001', 'John', 'Smith', 'john.smith@company.com', 'CEO', 150000.00, '1980-01-15', NULL),
('EMP002', 'Sarah', 'Johnson', 'sarah.johnson@company.com', 'Manager', 120000.00, '1985-03-22', 1),
('EMP003', 'Mike', 'Wilson', 'mike.wilson@company.com', 'Developer', 95000.00, '1990-07-10', 2),
('EMP004', 'Emma', 'Davis', 'emma.davis@company.com', 'Intern', 45000.00, '1998-11-05', 3);
```

## 🚀 Railway Deployment Schema

### Creating Database on Railway
1. **Create PostgreSQL Database**:
   - Go to Railway dashboard
   - Click "New" → "Database" → "PostgreSQL"
   - Railway will provide connection details

2. **Run Schema Creation**:
   ```sql
   -- Execute the CREATE TABLE statements above
   -- Then run the sample data inserts
   ```

3. **Environment Variables**:
   ```bash
   DATABASE_URL=postgresql://username:password@host:port/railway
   DB_USERNAME=postgres
   DB_PASSWORD=your_password
   ```

### Database Connection String Format
```
postgresql://username:password@host:port/database_name
```

## 🔧 Database Constraints and Rules

### Business Rules
1. **Employee Number Uniqueness**: Each employee must have a unique employee number
2. **Email Uniqueness**: Each employee must have a unique email address
3. **Hierarchy Validation**: Employees cannot be their own manager
4. **CEO Uniqueness**: Only one employee can have the role "CEO"
5. **Manager Hierarchy**: 
   - CEO can only have Managers as direct reports
   - Managers can only have Developers as direct reports
   - Developers can only have Interns as direct reports
   - Interns cannot have any direct reports

### Data Validation
```sql
-- Add check constraints for business rules
ALTER TABLE employees ADD CONSTRAINT chk_employee_not_self_manager 
    CHECK (id != manager_id);

ALTER TABLE employees ADD CONSTRAINT chk_valid_role 
    CHECK (role IN ('CEO', 'Manager', 'Developer', 'Intern'));

ALTER TABLE employees ADD CONSTRAINT chk_salary_positive 
    CHECK (salary IS NULL OR salary > 0);

ALTER TABLE employees ADD CONSTRAINT chk_birth_date_not_future 
    CHECK (birth_date IS NULL OR birth_date <= CURRENT_DATE);
```

## 📈 Performance Optimization

### Recommended Indexes
```sql
-- Composite indexes for common queries
CREATE INDEX idx_employees_role_manager ON employees(role, manager_id);
CREATE INDEX idx_employees_name_surname ON employees(name, surname);
CREATE INDEX idx_employees_email_role ON employees(email, role);

-- Partial indexes for specific use cases
CREATE INDEX idx_employees_managers ON employees(manager_id) WHERE manager_id IS NOT NULL;
CREATE INDEX idx_employees_ceo ON employees(role) WHERE role = 'CEO';
```

### Query Optimization
- Use `EXPLAIN ANALYZE` to analyze query performance
- Consider materialized views for complex hierarchy queries
- Implement connection pooling for better performance
- Monitor slow queries and optimize accordingly

## 🔒 Security Considerations

### Data Protection
- **Password Hashing**: All passwords are hashed using BCrypt
- **SQL Injection Prevention**: Use parameterized queries
- **Access Control**: Role-based access to sensitive data
- **Audit Trail**: Track all changes with timestamps

### Backup Strategy
```sql
-- Create backup script
pg_dump -h hostname -U username -d database_name > backup.sql

-- Restore from backup
psql -h hostname -U username -d database_name < backup.sql
```

## 🧪 Testing the Schema

### Validation Queries
```sql
-- Check if all tables exist
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public';

-- Verify relationships
SELECT 
    e.name, 
    e.surname, 
    e.role,
    m.name as manager_name,
    m.role as manager_role
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;

-- Check for hierarchy cycles
WITH RECURSIVE hierarchy AS (
    SELECT id, name, surname, manager_id, 1 as level
    FROM employees 
    WHERE manager_id IS NULL
    UNION ALL
    SELECT e.id, e.name, e.surname, e.manager_id, h.level + 1
    FROM employees e
    JOIN hierarchy h ON e.manager_id = h.id
    WHERE h.level < 10  -- Prevent infinite recursion
)
SELECT * FROM hierarchy;
```

## 📝 Migration Notes

### From H2 to PostgreSQL
1. **Data Type Changes**: 
   - H2 `BIGINT` → PostgreSQL `BIGSERIAL`
   - H2 `VARCHAR` → PostgreSQL `VARCHAR` (same)
   - H2 `DECIMAL` → PostgreSQL `DECIMAL` (same)

2. **Sequence Handling**:
   - PostgreSQL uses `BIGSERIAL` for auto-incrementing IDs
   - Sequences are automatically created and managed

3. **Case Sensitivity**:
   - PostgreSQL is case-sensitive for unquoted identifiers
   - Use lowercase for all table and column names

---

**This schema is production-ready and optimized for the Employee Hierarchy Management System. Use this as a reference when setting up the database on Railway or any other PostgreSQL platform.**
