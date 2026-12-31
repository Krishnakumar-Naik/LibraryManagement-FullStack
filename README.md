# Library Management System

A full-stack Java web application for managing library books, members, and book circulation. It provides an admin-facing dashboard for tracking inventory, registering readers, issuing books, processing returns, and monitoring overdue items.

The application uses JSP pages for the user interface, Jakarta Servlets for request handling, DAO classes for database operations, and MySQL for persistent storage.

## Table of Contents

- [Features](#features)
- [Technologies](#technologies)
- [Project Structure](#project-structure)
- [Application Workflow](#application-workflow)
- [Database Overview](#database-overview)
- [Installation and Configuration](#installation-and-configuration)
- [Running the Project](#running-the-project)
- [Page Overview](#page-overview)
- [Future Improvements](#future-improvements)

## Features

**Authentication**
- Admin registration, login, and logout
- Password recovery

**Books**
- Add, view, search, update, and delete books
- Track total and available copies
- Browse books by category

**Members**
- Add, view, search, update, and delete members

**Circulation**
- Issue books to registered members
- Automatically calculate 30-day due dates
- View issued, returned, and overdue records
- Filter issues by status
- Mark issued books as returned

**Dashboard**
- Summaries for books, members, and circulation

## Technologies

| Technology | Purpose |
|---|---|
| Java 22 | Core application language |
| Jakarta Servlet | Server-side request and response handling |
| JSP | Dynamic web pages |
| JDBC | MySQL database access |
| MySQL | Relational data storage |
| HTML5 | Page structure |
| CSS3 | Responsive styling and layout |
| Eclipse IDE | Java project management |
| Apache Tomcat | Web application server |
| MySQL Connector/J | JDBC MySQL driver |

## Project Structure

```text
LibraryManagement-FullStack/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/library/
│       │       ├── connection/
│       │       │   └── Connect.java
│       │       ├── dao/
│       │       │   ├── AdminDao.java
│       │       │   ├── AdminDaoImp.java
│       │       │   ├── BookDao.java
│       │       │   ├── BookDaoImp.java
│       │       │   ├── IssueDao.java
│       │       │   ├── IssueDaoImp.java
│       │       │   ├── MemberDao.java
│       │       │   └── MemberDaoImp.java
│       │       ├── dto/
│       │       │   ├── Admin.java
│       │       │   ├── Book.java
│       │       │   ├── Issue.java
│       │       │   └── Member.java
│       │       └── servlet/
│       │           ├── Login.java
│       │           ├── Signup.java
│       │           ├── ForgotPassword.java
│       │           ├── Logout.java
│       │           ├── BookManage.java
│       │           └── ...
│       └── webapp/
│           ├── css/
│           │   ├── dashboard.css
│           │   ├── managebooks.css
│           │   ├── membermanage.css
│           │   ├── issuemanage.css
│           │   └── style.css
│           ├── WEB-INF/
│           │   ├── lib/
│           │   └── web.xml
│           ├── signup.jsp
│           ├── login.jsp
│           ├── dashboard.jsp
│           ├── bookmanage.jsp
│           ├── membermanage.jsp
│           ├── issuemanage.jsp
│           ├── explore.jsp
│           └── listbooks.jsp
├── .classpath
├── .project
├── .settings/
└── .gitignore
```

## Application Workflow

1. An admin registers through `signup.jsp`.
2. The signup servlet validates the password confirmation and saves the account in the `ADMIN` table.
3. The admin signs in using `login.jsp`.
4. A successful login creates an HTTP session and redirects the admin to `dashboard.jsp`.
5. The dashboard loads counts from the book, member, and issue tables.
6. The admin manages books and members through their management pages.
7. To issue a book, the admin provides a book ID and member ID.
8. The issue is stored with the issue date, a 30-day due date, and an initial status of `ISSUED`.
9. The issue management page lets the admin filter records and mark books as returned.
10. Returning a book updates the issue status and sets the return date to the current database date.

## Database Overview

The application expects a MySQL database named `librarymanagement`.

| Table | Primary Purpose |
|---|---|
| `ADMIN` | Admin names, emails, and passwords |
| `BOOK` | Book details, ISBN, and copy counts |
| `MEMBER` | Member registration and contact information |
| `ISSUE` | Book issue records, due dates, return dates, and status |

Connection settings are defined in `src/main/java/com/library/connection/Connect.java`:

```text
URL:      jdbc:mysql://localhost:3306/librarymanagement
Username: root
Password: <your_mysql_password>
```

## Installation and Configuration

### Prerequisites

- JDK 22 or later
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 10 or later
- MySQL Server 8 or later
- MySQL Workbench or another MySQL client
- Git

### Clone the Repository

```bash
git clone https://github.com/Krishnakumar-Naik/LibraryManagement-FullStack.git
cd LibraryManagement-FullStack
```

### Create the Database

```sql
CREATE DATABASE librarymanagement;
USE librarymanagement;

CREATE TABLE ADMIN (
    ADMIN_ID INT PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(150) NOT NULL UNIQUE,
    PASSWORD VARCHAR(255) NOT NULL
);

CREATE TABLE BOOK (
    BOOK_ID INT PRIMARY KEY AUTO_INCREMENT,
    TITLE VARCHAR(255) NOT NULL,
    AUTHOR VARCHAR(255),
    CATEGORY VARCHAR(100),
    ISBN VARCHAR(100) UNIQUE,
    TOTAL_COPIES INT NOT NULL,
    AVAILABLE_COPIES INT NOT NULL
);

CREATE TABLE MEMBER (
    MEMBER_ID INT PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(150),
    PHONE BIGINT,
    ADDRESS VARCHAR(255),
    REGISTRATION_DATE DATETIME
);

CREATE TABLE ISSUE (
    ISSUE_ID INT PRIMARY KEY AUTO_INCREMENT,
    BOOK_ID INT NOT NULL,
    MEMBER_ID INT NOT NULL,
    ISSUE_DATE DATETIME,
    DUE_DATE DATETIME,
    RETURN_DATE DATETIME,
    STATUS VARCHAR(30),
    FOREIGN KEY (BOOK_ID) REFERENCES BOOK(BOOK_ID),
    FOREIGN KEY (MEMBER_ID) REFERENCES MEMBER(MEMBER_ID)
);
```

### Configure MySQL Credentials

Open `src/main/java/com/library/connection/Connect.java` and update the values:

```java
String url = "jdbc:mysql://localhost:3306/librarymanagement";
String user = "root";
String pass = "your_mysql_password";
```

## Running the Project

1. Open Eclipse and select **File > Import**.
2. Choose **General > Existing Projects into Workspace**.
3. Select the cloned project directory.
4. Verify that Java 22 is configured in the Eclipse JRE settings.
5. Confirm that the MySQL Connector/J JAR is in `src/main/webapp/WEB-INF/lib/`.
6. Configure Apache Tomcat in Eclipse and add the project to the server.
7. Start MySQL, then start Tomcat.
8. Open `http://localhost:8080/LibraryManagement/`.

The welcome page is `signup.jsp`. If the URL returns a 404, check the project's web context root and the Tomcat port.

## Page Overview

### Dashboard

The primary administrative overview and entry point for all management features.

- Displays registered books, total copies, and available copies
- Displays the number of registered members
- Displays total issues, returns, active issues, and overdue items
- Links to book, member, and issue management, and category exploration
- Shows the logged-in admin's name
- Includes logout and floating navigation controls

<img src="screenshots/dashboard.png" alt="Dashboard" width="700" style="border-radius:10px">

### Book Management

Displays the library collection and lets the admin manage book records.

- Lists title, author, category, ISBN, total copies, and available copies
- Supports searching by title
- **Add Book:** enter the title, author, category, ISBN, and copy counts in a modal to add a new book
- **Update Book:** edit a book's title, author, category, total copies, and available copies (the record is identified by its ISBN)
- **Delete Book:** remove a book using the delete action
- Links back to the dashboard

<img src="screenshots/view-books.png" alt="Book Management" width="700" style="border-radius:10px">

### Member Management

Displays registered members and lets the admin manage their records.

- Lists name, email, phone number, address, and registration date
- Supports searching by name
- **Add Member:** register a reader with a name, email, phone number, and address
- **Update Member:** edit a member's name, email, phone number, and address
- **Remove Member:** delete a member using the remove action
- Links back to the dashboard

<img src="screenshots/view-members.png" alt="Member Management" width="700" style="border-radius:10px">

### Issue Management

Displays the library circulation record and lets the admin manage book issues.

- Lists issue ID, book ID, member ID, issue date, due date, return date, and status
- Supports filtering between all issues and individual status values
- Identifies overdue records based on due date and status
- **Add Issue:** enter a book ID and member ID; the issue is recorded with the current date, a due date 30 days later, and the status `ISSUED`
- **Return Book:** mark an active issue as returned

<img src="screenshots/view-issues.png" alt="Issue Management" width="700" style="border-radius:10px">

### Explore Collection

Lets the user explore the library's books by category.

- Displays the available book categories
- Clicking a category returns a table of the books in that category

<img src="screenshots/explore-collection.png" alt="Explore Collection" width="700" style="border-radius:10px">


## Future Improvements

- Password hashing and more secure account recovery
- Role-based access control
- REST API support
- Persistent login and stronger session security
- Automated fine calculation
- Book reservation and waitlist support
- Docker-based deployment
