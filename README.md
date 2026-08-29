# 📚 ReadCycle

> **Buy less. Read more. Give every book another chapter.**

ReadCycle is an online marketplace designed to make buying and selling pre-owned books simple, affordable, and convenient. The platform connects people who have books they no longer need with readers looking for quality books at lower prices.

Instead of letting used books sit on shelves collecting dust, ReadCycle puts them back into circulation.

---

## 🎯 Problem Statement

Books often become unused after a semester, exam, or a single read. At the same time, students and readers frequently spend a significant amount of money purchasing new books.

This creates a simple problem:

**Unused books are sitting with one person while someone else is searching for the same book.**

ReadCycle aims to bridge that gap through an easy-to-use online buying and selling platform.

---

## 🎓 Project Purpose

ReadCycle was developed as a practical project to understand web application development and the implementation of a real-world online marketplace.

The project focuses on combining **software development, database management, user experience, and problem-solving** into one application.

---

## 💡 How ReadCycle Solves It

ReadCycle creates a cycle where books can continuously move from one reader to another:

**📖 List a Book → 🔎 Discover a Book → 🛒 Add to Cart → 💳 Purchase → ♻️ Give It Another Life**

### For Sellers

- Create and manage book listings
- Add book details and pricing
- Make previously unused books available to other readers
- Manage their listed books

### For Buyers

- Browse available books
- Search for books easily
- View book information and pricing
- Add books to a cart
- Purchase books through the platform

---

## ✨ Key Features

- 👤 **User Authentication** – Registration and login functionality
- 📚 **Book Listings** – Add and manage books available for sale
- 🔍 **Book Search** – Find books based on available information
- 🗂️ **Book Categories** – Organize books for easier discovery
- 🛒 **Shopping Cart** – Add and manage books before purchasing
- 📦 **Order Management** – Handle book purchase information
- 🖥️ **Responsive Interface** – Designed to provide a smooth browsing experience
- 🗄️ **Database Management** – Store and manage users, books, carts, and orders

---

## 🛠️ Technologies Used

| Technology     | Purpose                       |
| -------------- | ----------------------------- |
| **HTML**       | Structure of web pages        |
| **CSS**        | Styling and layout            |
| **Bootstrap**  | Responsive UI components      |
| **ASP.NET**    | Backend and application logic |
| **C#**         | Server-side programming       |
| **SQL Server** | Database management           |

---

## 🏗️ Core Modules

### 👤 User Module

Handles user registration, login, authentication, and user-related information.

### 📚 Book Module

Allows sellers to add books and manage book information such as title, category, price, condition, and availability.

### 🔎 Search & Browse Module

Helps buyers discover books available on the platform.

### 🛒 Cart Module

Allows users to collect multiple books before completing their purchase.

### 📦 Order Module

Manages purchased books and stores relevant order information.

### 🗄️ Database Module

Maintains application data and establishes relationships between users, books, carts, and orders.

---

## 🔄 Application Flow

```text
                ┌──────────────┐
                │     User     │
                └──────┬───────┘
                       │
              ┌────────▼────────┐
              │ Register / Login│
              └────────┬────────┘
                       │
             ┌─────────┴─────────┐
             │                   │
       ┌─────▼─────┐       ┌─────▼─────┐
       │   Seller  │       │   Buyer   │
       └─────┬─────┘       └─────┬─────┘
             │                   │
       Add / Manage        Browse / Search
          Books                Books
             │                   │
             │             ┌─────▼─────┐
             │             │    Cart   │
             │             └─────┬─────┘
             │                   │
             └─────────┬─────────┘
                       │
                 ┌─────▼─────┐
                 │   Order   │
                 └───────────┘
```

---

## 🗃️ Database

The database stores the core information required by the platform, including:

- Users
- Books
- Categories
- Cart items
- Orders
- Order details

The database is designed to keep the application's data organized and connected through appropriate relationships.

---

## 📖 What I Learned

ReadCycle was not just about creating another CRUD application. It helped me understand how a real-world marketplace can be broken down into smaller modules and connected together.

### Technical Learnings

- Building a full-stack web application
- Connecting frontend interfaces with backend logic
- Working with SQL Server databases
- Implementing CRUD operations
- Managing user sessions and authentication
- Designing relational database structures
- Building search and filtering functionality
- Implementing shopping cart and order workflows
- Creating responsive interfaces with Bootstrap

### Problem-Solving Learnings

The biggest learning was understanding how to take a simple real-world problem and convert it into a functional software system.

A book sitting unused on a shelf became the starting point for designing:

**Users → Listings → Search → Cart → Orders → Database**

---

## 🌱 Future Improvements

Some features that can be added in future versions:

- 💳 Online payment integration
- ⭐ Book ratings and reviews
- 💬 Buyer-seller communication
- ❤️ Wishlist functionality
- 📍 Location-based book discovery
- 📦 Delivery tracking
- 🔔 Notifications
- 📊 Seller dashboard and analytics
- 🛡️ Improved security and authorization
- 📱 Progressive Web App / mobile application

---

## 👨‍💻 Author

**Nishchay Modi**

Built with curiosity, code, and a lot of debugging.

---

## ⭐ Support

If you find this project interesting, consider giving the repository a ⭐.

**Every book deserves another reader.  
Every reader deserves an affordable book.  
That's the cycle. ♻️📚**
