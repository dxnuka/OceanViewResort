# OceanView Resort – Hotel Reservation System

## Overview
OceanView Resort is a web-based hotel reservation system developed using **Java (Jakarta EE), JSP, Servlets, and MySQL**.  
The system allows customers to make room reservations while enabling staff members to manage reservations, bills, and customer requests efficiently.

The application follows a **3-tier architecture** consisting of a presentation layer (JSP), business logic layer (Servlets/DAO), and data layer (MySQL database).

---

## Features

### Customer Features
- User registration and login
- View available room types
- Make room reservations
- View reservation status (Pending / Approved / Declined)
- View and print reservation bills
- Customer help page

### Staff Features
- Secure staff login
- View and manage reservations
- Approve or decline reservations
- Add messages for customers
- View and update bills
- Mark bills as paid
- Staff help page

---

## Technologies Used

**Backend**
- Java (Jakarta EE)
- Servlets
- JSP
- JSTL

**Frontend**
- HTML5
- CSS3
- JavaScript

**Database**
- MySQL

**Server**
- Apache Tomcat 10

**Version Control**
- Git & GitHub

---

## System Architecture

The system follows a **3-tier architecture**:

1. **Presentation Layer**
   - JSP pages
   - HTML/CSS UI

2. **Application Layer**
   - Servlets
   - DAO classes
   - Business logic

3. **Data Layer**
   - MySQL database
   - Tables for users, rooms, reservations, and bills

---

## Project Structure
OceanViewResort
│
├── src
│ ├── com.oceanview.dao
│ ├── com.oceanview.model
│ ├── com.oceanview.servlet
│ └── com.oceanview.database
│
├── webapp
│ ├── jsp
│ ├── css
│ └── images
│
└── SQL
└── database scripts


---

## Setup Instructions

1. Clone the repository
git clone https://github.com/dxnuka/OceanViewResort.git


2. Import the project into **IntelliJ IDEA or Eclipse**.

3. Configure **Apache Tomcat 10**.

4. Create the MySQL database and run the SQL scripts.

5. Deploy the project and run it through Tomcat.

---

## Security Features
- Session-based authentication
- Role-based access control (Customer / Staff)
- AuthFilter for protected pages
- Input validation for forms

---

## Author
**dxnuka**

---

## Repository
Project Link:  
https://github.com/dxnuka/OceanViewResort
