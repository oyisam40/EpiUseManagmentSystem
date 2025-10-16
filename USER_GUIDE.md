# Employee Hierarchy Management System - User Guide

## 📖 Table of Contents
1. [Getting Started](#getting-started)
2. [Authentication](#authentication)
3. [Employee Directory (Index Page)](#employee-directory-index-page)
4. [Admin Dashboard](#admin-dashboard)
5. [Manager Portal](#manager-portal)
6. [Search and Filtering](#search-and-filtering)
7. [Organization Hierarchy](#organization-hierarchy)
8. [Troubleshooting](#troubleshooting)

## 🚀 Getting Started

### Accessing the Application
1. Open your web browser and navigate to: `http://localhost:8087`
2. You will be automatically redirected to the login page
3. Use the provided credentials to log in based on your role

### Default Credentials
| Role | Username | Password | What You Can Do |
|------|----------|----------|-----------------|
| **Admin** | `admin@epiuse.com` | `admin123` | Full access to all features, create/edit/delete employees, view salaries |
| **Manager** | `manager@company.com` | `manager123` | View team members, access manager dashboard |
| **Employee** | `employee@company.com` | `employee123` | View employee directory, basic search |

## 🔐 Authentication

### Logging In
1. Click the **"Login"** button on the main page
2. Enter your username and password
3. Click **"Sign in"**
4. You will be automatically redirected based on your role:
   - **Admin** → Admin Dashboard
   - **Manager** → Manager Portal
   - **Employee** → Employee Directory

### Logging Out
1. Click your username in the top-right corner
2. Click **"Logout"**
3. You will be redirected to the login page

### Session Management
- Your session remains active until you log out or the token expires
- If your session expires, you'll be prompted to log in again
- You can stay logged in across browser sessions

## 👥 Employee Directory (Index Page)

The Employee Directory is the main page where all users can view employee information.

### Features Available to All Users
- **Employee List**: View all employees in a table format
- **Search**: Search by employee name or surname
- **Filter**: Filter employees by role
- **Pagination**: Navigate through large employee lists
- **Organization Chart**: Visual hierarchy view of the organization

### Table Columns
| Column | Description | Visible To |
|--------|-------------|------------|
| **Avatar** | Profile picture (Gravatar or uploaded) | Everyone |
| **Name** | Employee's full name | Everyone |
| **Role** | Employee's job role | Everyone |
| **Employee #** | Unique employee number | Everyone |
| **Email** | Clickable email address | Everyone |
| **Salary** | Employee salary | Admin only |
| **Manager** | Direct manager's name | Everyone |
| **Actions** | Edit/Delete buttons | Admin only |

### Admin-Only Features
- **"Go to Admin"** button appears for admin users
- **Salary column** is visible only to admin users
- Access to full CRUD operations

## 🛠️ Admin Dashboard

The Admin Dashboard provides comprehensive employee management capabilities.

### Dashboard Overview
The dashboard displays key metrics:
- **Total Employees**: Count of all employees
- **Managers**: Number of employees who manage others
- **Average Salary**: Company-wide average salary
- **Recent Additions**: New employees added recently

### Employee Management
#### Creating a New Employee
1. Click **"+ Add Employee"** button
2. Fill in all required fields:
   - Employee Number (must be unique)
   - Name and Surname
   - Email address
   - Role (CEO, Manager, Developer, Intern)
   - Salary
   - Birth Date
   - Manager (optional - follows hierarchy rules)
   - Profile Picture (optional - upload custom image or use Gravatar)
3. Click **"Save"**

#### Editing an Employee
1. Find the employee in the table
2. Click the **"Edit"** button next to their name
3. Modify the required fields
4. Click **"Save"**

#### Deleting an Employee
1. Find the employee in the table
2. Click the **"Delete"** button next to their name
3. Confirm the deletion in the popup dialog
   - **Note**: You cannot delete employees who have subordinates

### Navigation Tabs
- **Dashboard**: Overview metrics and statistics
- **Employee Management**: Full CRUD operations and employee list
- **Organization Chart**: Visual hierarchy view
- **Messages**: Communication features (coming soon)
- **Performance Management**: Performance tracking (coming soon)
- **Reports & Analytics**: Reporting features (coming soon)

### Search and Filtering (Admin)
- **Search**: Type in the search box to find employees by name
- **Role Filter**: Filter employees by specific roles
- **Page Size**: Choose how many employees to display per page (10, 20, or 50)
- **Sort**: Click column headers to sort by that field

## 👨‍💼 Manager Portal

The Manager Portal provides team-specific management capabilities.

### Manager Dashboard
- **Team Headcount**: Number of direct reports
- **Open Positions**: Available positions in your team
- **Pending Approvals**: Items waiting for your approval
- **Overdue 1:1s**: Performance review items that need attention
- **Recent Additions**: New team members
- **Average Salary**: Team salary average

### Team Management
- **Direct Reports**: View all employees who report directly to you
- **Team Hierarchy**: Visual representation of your team structure
- **Performance Notes**: Add and manage performance notes for team members

## 🔍 Search and Filtering

### Basic Search
1. Enter search terms in the search box
2. The system searches through employee names and surnames
3. Results update automatically as you type

### Advanced Filtering
1. **Role Filter**: Enter a specific role to filter employees
   - Example: "Manager", "Developer", "Analyst"
2. **Page Size**: Choose how many results to display per page
3. **Apply**: Click to apply your filters
4. **Reset**: Click to clear all filters and return to full list

### Pagination
- Use **"« Prev"** and **"Next »"** buttons to navigate between pages
- Page information shows current page and total pages
- Example: "Page 2 of 5 — 47 total"

## 🏢 Organization Hierarchy

### Viewing the Hierarchy
1. Click the **"Hierarchy"** tab
2. The organization chart displays as an expandable tree
3. Each node shows:
   - Employee name and surname
   - Role
   - Avatar (Gravatar from email)

### Navigating the Hierarchy
- **Expand**: Click the **"▾"** button to show subordinates
- **Collapse**: Click the **"▸"** button to hide subordinates
- **Root Level**: Top-level employees (those without managers) appear at the top

### Hierarchy Features
- **Visual Structure**: Clear tree-like representation
- **Expandable Nodes**: Click to show/hide team members
- **Role Information**: Each employee's role is displayed
- **Manager Relationships**: Clear reporting structure

## 🎨 Theme and Customization

### Dark/Light Theme
- Click the theme toggle button (🌙/☀️) in the header
- Your preference is saved and restored on next visit
- Available on both index and admin pages

### Responsive Design
- The application works on desktop, tablet, and mobile devices
- Tables adapt to screen size
- Navigation collapses on smaller screens

## 🔧 Troubleshooting

### Common Issues

#### "Invalid Credentials" Error
- **Solution**: Double-check your username and password
- **Default credentials**: See the [Authentication](#authentication) section above

#### Can't See Salary Information
- **Cause**: Only admin users can see salary information
- **Solution**: Log in with admin credentials or contact your administrator

#### Can't Delete an Employee
- **Cause**: Employee has subordinates who report to them
- **Solution**: First reassign or delete the subordinates, then delete the manager

#### Page Not Loading
- **Solution**: 
  1. Check your internet connection
  2. Refresh the page (F5 or Ctrl+R)
  3. Clear browser cache
  4. Try a different browser

#### Search Not Working
- **Solution**:
  1. Make sure you're typing in the correct search box
  2. Try searching for partial names
  3. Clear filters and try again

### Getting Help
- **API Documentation**: Visit `/swagger-ui.html` for technical API details
- **Database Console**: Access `/h2-console` for database inspection (development only)
- **Contact Support**: Create an issue in the repository or contact techrecruit@epiuse.com

## 📱 Mobile Usage

### Mobile-Friendly Features
- **Responsive Tables**: Tables scroll horizontally on mobile
- **Touch Navigation**: All buttons and links are touch-friendly
- **Collapsible Menu**: Navigation menu collapses on small screens
- **Optimized Forms**: Input fields are properly sized for mobile

### Mobile Tips
- Use landscape orientation for better table viewing
- Pinch to zoom if needed
- Use the search function to quickly find employees
- The hierarchy view works well on mobile devices

## 🔒 Security Best Practices

### Password Security
- Use strong passwords
- Don't share your login credentials
- Log out when using shared computers

### Data Privacy
- Only view employee data you're authorized to see
- Don't share sensitive information like salaries
- Report any security concerns immediately

---

**Need more help?** Check out the [Technical Documentation](TECH_DOC.md) or contact support at techrecruit@epiuse.com.

