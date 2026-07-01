# 🏡 Real Estate Portal

A full-stack web application for browsing, listing, and booking real estate properties. Built as an Object-Oriented Programming (OOP) project using **Java Servlets**, **JSP**, and **Maven**, the system supports two distinct user roles — **Buyers** and **Sellers** — with features including property listings, bookings, inquiries, reviews, and favorites.

---

## 📋 Table of Contents

- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Data Structures & Algorithms](#-data-structures--algorithms)
- [Getting Started](#-getting-started)
- [Usage](#-usage)
- [OOP Concepts Applied](#-oop-concepts-applied)

---

## ✨ Features

### 👤 Buyer (User)
- Register and login with role-based authentication
- Browse all property listings
- Search and sort properties by price (ascending/descending) using **QuickSort**
- Book a property and view booking history
- Add properties to favorites
- Submit inquiries to sellers
- Write and view property reviews
- Update or delete profile

### 🏠 Seller
- Secure seller login
- Add, edit, and delete property listings (with image upload)
- View all bookings made on their properties
- Manage incoming inquiries from buyers
- View all reviews/comments on their listings
- Update or delete their account

---

## 🛠 Tech Stack

| Layer        | Technology                          |
|--------------|--------------------------------------|
| Language     | Java 22                              |
| Web Layer    | JSP (JavaServer Pages), HTML, CSS    |
| Servlets     | Jakarta Servlet API 6.1.0            |
| Build Tool   | Apache Maven (WAR packaging)         |
| Server       | Apache Tomcat (or any Jakarta EE server) |
| Data Storage | Flat-file (`.txt` based persistence) |
| Testing      | JUnit Jupiter 5.11.0                 |
| Icons        | Font Awesome 6.5.0                   |

---

## 📁 Project Structure

```
oop-project-main/
├── pom.xml                             # Maven build configuration
└── src/
    └── main/
        ├── java/
        │   └── com/example/demo/
        │       ├── models/             # Domain model classes
        │       │   ├── User.java
        │       │   ├── Seller.java
        │       │   ├── Property.java
        │       │   ├── Booking.java
        │       │   ├── Review.java
        │       │   └── Media.java
        │       ├── servelts/           # HTTP Servlet controllers
        │       │   ├── user/           # Auth, Register, Profile management
        │       │   ├── property/       # Add, Edit, Delete, Favorite
        │       │   ├── booking/        # Booking operations
        │       │   ├── inquiry/        # Inquiry management
        │       │   ├── review/         # Review management
        │       │   ├── seller/         # Seller-specific operations
        │       │   ├── FileUploadServlet.java
        │       │   └── QuickSortProperty.java
        │       ├── service/            # Business logic layer
        │       │   ├── UserManager.java
        │       │   ├── PropertyManager.java
        │       │   ├── BookingManager.java
        │       │   ├── InquiryManager.java
        │       │   ├── ReviewManager.java
        │       │   └── MediaService.java
        │       ├── bst/                # Binary Search Tree data structure
        │       │   ├── PropertyTree.java
        │       │   └── PropertyNode.java
        │       └── utils/              # Utility classes
        │           ├── BST.java        # Generic BST implementation
        │           ├── FileHandler.java
        │           └── FileHandler1.java
        └── webapp/                     # Frontend JSP pages & assets
            ├── index.jsp               # Entry point (redirects to main page)
            ├── mainpage.jsp            # Landing page
            ├── login.jsp               # Login (User & Seller tabs)
            ├── register.jsp            # New user registration
            ├── add-property.jsp        # Seller: add listing
            ├── editproperty.jsp        # Seller: edit listing
            ├── view-property.jsp       # Property detail view
            ├── sellerdashboard.jsp     # Seller dashboard
            ├── favorites.jsp           # Buyer: saved properties
            ├── book-property.jsp       # Booking form
            ├── viewBookings.jsp        # Booking history
            ├── inquiry.jsp             # Inquiry form
            ├── viewinquiries.jsp       # Seller: view messages
            ├── addreview.jsp           # Add a review
            ├── all-comments.jsp        # View all reviews
            ├── updateProfile.jsp       # Profile editor
            ├── header.jsp              # Shared header component
            ├── css/                    # Stylesheets
            └── images/                 # Property images
```

---

## 🔢 Data Structures & Algorithms

This project applies key DSA concepts as part of the OOP curriculum:

| DSA Concept             | Implementation                                                  |
|-------------------------|-----------------------------------------------------------------|
| **Binary Search Tree**  | `BST<T>` generic class for ordered property storage/search     |
| **Property BST**        | `PropertyTree` / `PropertyNode` for property-specific BST      |
| **QuickSort**           | `QuickSortProperty.java` — sorts property listings by price    |
| **File-based Storage**  | `FileHandler.java` — CRUD operations on flat `.txt` files      |

---

## 🚀 Getting Started

### Prerequisites

- **Java 22** or higher
- **Apache Maven 3.6+**
- **Apache Tomcat 10+** (compatible with Jakarta EE 9+)
- An IDE such as IntelliJ IDEA or Eclipse

### Build the Project

```bash
# Clone or download the project
cd oop-project-main

# Build the WAR file
./mvnw clean package

# Or on Windows
mvnw.cmd clean package
```

The WAR file will be generated at:
```
target/demo-1.0-SNAPSHOT.war
```

### Deploy to Tomcat

1. Copy the generated WAR file into Tomcat's `webapps/` directory.
2. Start Tomcat (`./bin/startup.sh` on macOS/Linux or `startup.bat` on Windows).
3. Open your browser and navigate to:

```
http://localhost:8080/demo-1.0-SNAPSHOT/
```

---

## 🖥 Usage

| Action                    | URL / Page                |
|---------------------------|---------------------------|
| Landing Page              | `mainpage.jsp`            |
| Login (User or Seller)    | `login.jsp`               |
| Register                  | `register.jsp`            |
| Browse Properties         | User Dashboard            |
| Seller Dashboard          | `sellerdashboard.jsp`     |
| Add Property              | `add-property.jsp`        |
| Book a Property           | `book-property.jsp`       |
| View Bookings             | `viewBookings.jsp`        |
| Manage Inquiries          | `viewinquiries.jsp`       |
| View/Add Reviews          | `all-comments.jsp`        |

---

## 🧩 OOP Concepts Applied

| Concept           | Where Applied                                                      |
|-------------------|--------------------------------------------------------------------|
| **Encapsulation** | All model classes (`User`, `Property`, `Booking`, etc.) use private fields with getters/setters |
| **Inheritance**   | `Seller` extends `User` for role-based hierarchy                   |
| **Abstraction**   | Service classes (`UserManager`, `PropertyManager`, etc.) abstract file I/O logic from servlets |
| **Generics**      | `BST<T extends Comparable<T>>` is a type-safe generic data structure |
| **Layered Architecture** | Models → Services → Servlets → JSP Views (MVC-like separation) |

---

## 👥 Authors

> This project was developed as part of an Object-Oriented Programming course assignment.

---

## 📄 License

This project is for academic purposes only.
