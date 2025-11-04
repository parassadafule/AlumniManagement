# 🎓 Alumni Management Platform - GradLink

A comprehensive web-based alumni management platform that connects graduates, fosters professional networking, and provides mentorship opportunities. Built with Java EE technologies, this platform serves as a bridge between alumni and current students.

## 🌟 Features

### 👥 User Management
- **Dual User System**: Separate registration and login for Alumni and Students
- **Secure Authentication**: Session-based authentication with role-based access control
- **Profile Management**: Comprehensive profile editing for both user types
- **Password Security**: Secure password handling and session management

### 📚 Alumni Directory
- **Advanced Search**: Search alumni by name, department, or graduation year
- **Detailed Profiles**: View comprehensive alumni information including contact details
- **Networking Hub**: Connect with alumni from various departments and graduation years

### 🤝 Mentorship System
- **Program Posting**: Alumni can create and post mentorship programs
- **Request Management**: Students can request mentorship with personalized messages
- **Accept/Reject System**: Alumni can accept or reject mentorship requests
- **Status Tracking**: Real-time status updates for all mentorship interactions

### 📅 Event Management
- **Event Creation**: Alumni can create and manage events
- **Event Registration**: Students can view and register for events
- **Event Editing**: Full CRUD operations for event organizers
- **Event Details**: Comprehensive event information display

### 💼 Career Opportunities
- **Job Posting**: Alumni can post job opportunities with application links
- **Job Browsing**: Students can browse and apply to job listings
- **Job Management**: Full CRUD operations for job posters
- **Application Tracking**: Direct links to job applications

### 📖 Success Stories
- **Story Sharing**: Alumni can share their success stories and experiences
- **Story Reading**: Students can read inspiring alumni stories
- **Story Management**: Full editing capabilities for story owners

### 🎨 User Interface
- **Responsive Design**: Mobile-friendly responsive layouts
- **Role-Based Navigation**: Different sidebars and options for alumni vs students
- **Modern UI**: Clean, professional interface with consistent styling
- **Status Messages**: Comprehensive feedback system for all operations

## 🛠️ Technology Stack

### Backend
- **Java EE**: Enterprise Java with Servlets and JSP
- **JDBC**: Database connectivity and operations
- **MySQL**: Relational database management
- **Maven**: Build automation and dependency management

### Frontend
- **JSP**: JavaServer Pages for dynamic content
- **HTML5**: Semantic markup and structure
- **CSS3**: Responsive styling and animations
- **JavaScript**: Client-side interactivity

### Development Tools
- **Eclipse IDE**: Development environment
- **Tomcat**: Servlet container for deployment
- **Git**: Version control
- **MySQL Workbench**: Database design and management

## 📁 Project Structure

```
AlumniFinal/
├── database_schema.sql          # Database schema (if exists)
├── mock_data.sql                # Sample data and schema
├── README.md                    # Project documentation
└── src/main/
    ├── java/
    │   ├── DAO/                 # Data Access Objects
    │   │   ├── AlumniDao.java
    │   │   ├── EventDao.java
    │   │   ├── JobDao.java
    │   │   ├── MentorDao.java
    │   │   ├── MentorshipDao.java
    │   │   ├── StoriesDao.java
    │   │   ├── StudentDao.java
    │   │   └── UserDao.java
    │   ├── Entities/            # Entity/Model classes
    │   │   ├── Alumni.java
    │   │   ├── Event.java
    │   │   ├── Job.java
    │   │   ├── MentorProgram.java
    │   │   ├── MentorshipRequest.java
    │   │   ├── Stories.java
    │   │   ├── Student.java
    │   │   └── Users.java
    │   ├── Helper/              # Utility classes
    │   │   └── ConnectionProvider.java
    │   └── Servlet/             # Controller servlets
    │       ├── AlumniRegister.java
    │       ├── CreateEventServlet.java
    │       ├── DeleteEventServlet.java
    │       ├── DeleteJobServlet.java
    │       ├── LoginServlet.java
    │       ├── LogOut.java
    │       ├── PostJobServlet.java
    │       ├── PostMentorshipProgramServlet.java
    │       ├── RequestMentorshipServlet.java
    │       ├── StudentRegister.java
    │       ├── UpdateAlumniProfileServlet.java
    │       ├── UpdateEventServlet.java
    │       ├── UpdateJobServlet.java
    │       ├── UpdateMentorshipRequestServlet.java
    │       ├── UpdateStory.java
    │       └── UpdateStudentProfileServlet.java
    └── webapp/
        ├── AlumniDirectory.jsp
        ├── AlumniHome.jsp
        ├── AlumniProfilePage.jsp
        ├── css/
        │   ├── alumni-home.css
        │   ├── login.css
        │   ├── register.css
        │   └── student-home.css
        │   └── student-profile.css
        ├── Events.jsp
        ├── Jobs.jsp
        ├── Login.jsp
        ├── Mentorship.jsp
        ├── Register.jsp
        ├── Stories.jsp
        ├── StudentHome.jsp
        ├── StudentProfilePage.jsp
        ├── img/                   # Static assets
        ├── js/
        │   └── student-home.js
        └── WEB-INF/
            └── web.xml           # Deployment descriptor
```

## 🗄️ Database Schema

### Core Tables
- **`users`** - User authentication and roles
- **`alumni`** - Alumni profile information
- **`students`** - Student profile information
- **`alumni_stories`** - Success stories and experiences
- **`mentorship_programs`** - Available mentorship programs
- **`events`** - Event listings and details
- **`jobs`** - Job postings and opportunities
- **`mentorship_requests`** - Mentorship request tracking

### Key Relationships
- Users → Alumni/Students (1:1)
- Alumni → Events, Jobs, Mentorship Programs (1:M)
- Students → Mentorship Requests (1:M)
- Events/Jobs → Users (M:1)

## 🚀 Getting Started

### Prerequisites
- **Java JDK 8+**: Java Development Kit
- **Apache Tomcat 9+**: Servlet container
- **MySQL 8.0+**: Database server
- **Maven 3.6+**: Build tool
- **Eclipse IDE**: Recommended development environment

### Database Setup

1. **Install MySQL Server** and start the service
2. **Create Database**:
   ```sql
   CREATE DATABASE alumni;
   ```
3. **Run Schema Script**:
   ```bash
   mysql -u root -p alumni < mock_data.sql
   ```

### Application Setup

1. **Clone Repository**:
   ```bash
   git clone <repository-url>
   cd AlumniFinal
   ```

2. **Configure Database Connection** (⚠️ SECURITY IMPORTANT):
   - Copy `src/main/resources/db.properties.template` to `src/main/resources/db.properties`
   - Update the database credentials in `db.properties`:
   ```properties
   db.url=jdbc:mysql://localhost:3306/alumni?useSSL=false&serverTimezone=UTC&=true
   db.username=your_username
   db.password=your_secure_password
   ```
   - **🚨 SECURITY WARNING**: Never commit `db.properties` to version control! It contains sensitive credentials.

3. **Alternative: Environment Variables** (Recommended for production):
   - Set system environment variables:
   ```bash
   export DB_URL="jdbc:mysql://localhost:3306/alumni?useSSL=false&serverTimezone=UTC"
   export DB_USERNAME="your_username"
   export DB_PASSWORD="your_secure_password"
   ```

3. **Build Project**:
   ```bash
   mvn clean compile
   ```

4. **Deploy to Tomcat**:
   - Copy the project to Tomcat's `webapps` directory
   - Or use Eclipse to deploy directly to Tomcat server

5. **Start Application**:
   - Start Tomcat server
   - Access at: `http://localhost:8080/AlumniFinal`

## 📖 Usage Guide

### For Students
1. **Register**: Create account as student
2. **Login**: Access student dashboard
3. **Explore Directory**: Browse alumni profiles
4. **Read Stories**: View success stories
5. **Request Mentorship**: Apply to mentorship programs
6. **Browse Opportunities**: View events and job listings

### For Alumni
1. **Register**: Create account as alumni
2. **Complete Profile**: Update personal information
3. **Share Story**: Post success stories
4. **Create Events**: Organize alumni events
5. **Post Jobs**: Share career opportunities
6. **Manage Mentorship**: Accept/reject student requests

### Sample Test Data
- **Admin Alumni**: username: `alumni1`, password: `alu123`
- **Sample Student**: username: `student1`, password: `stu123`

## 📄 License

This project is developed for educational purposes. Feel free to use, modify, and distribute according to your needs.

**Happy Networking! 🎓🤝**