
# 💰 Personal Finance Manager (PFM)

An AI-powered personal finance management web application designed to help users manage income, track expenses, plan budgets, and gain meaningful financial insights through an interactive dashboard.

## 🏷️ Technology Badges

![Java](https://img.shields.io/badge/Java-17-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.2-green)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue)
![Spring AI](https://img.shields.io/badge/Spring%20AI-1.0.0-green)
![Ollama](https://img.shields.io/badge/Ollama-Llama%203.1-black)
![Maven](https://img.shields.io/badge/Maven-Build-red)
![Version](https://img.shields.io/badge/Version-1.0.0-blue)

## 📖 Project Overview

Personal Finance Manager is a full-stack Java web application that simplifies personal financial management.

The application allows users to monitor their financial activities, manage transactions, create budgets, visualize spending patterns, and receive AI-powered financial suggestions.

It integrates secure authentication, Google OAuth 2.0, email-based OTP verification, PostgreSQL database management, and a locally hosted AI model using Ollama.

## ✨ Key Features

### 🔐 Authentication and Security

- User registration and login
- Spring Security integration
- Google OAuth 2.0 authentication
- Forgot password functionality
- Email-based OTP verification
- Environment-based credential management

### 💵 Income and Expense Management

- Manage income and expense transactions
- Category-wise transaction management
- Monitor financial activities
- Track monthly income and expenses
- View financial summaries

### 📊 Interactive Dashboard

- Personalized welcome message
- Income and expense overview
- Category-wise expense visualization
- Income vs Expense chart
- Expense Trend chart
- Budget vs Expense chart
- Monthly financial insights

### 🎯 Budget Management

- Create and manage budgets
- Monitor spending against budgets
- Analyze budget utilization
- Improve financial planning

### 🤖 AI Financial Assistant

- AI-powered financial suggestions
- Natural language interaction
- Expense management guidance
- Budget planning assistance
- Local AI integration using Ollama
- Powered by Llama 3.1 8B
- No external AI API key required for local Ollama

### 📄 Reporting

- Financial report generation
- PDF generation using OpenPDF

## 🛠️ Technology Stack

| Category | Technology |
|----------|------------|
| Programming Language | Java 17 |
| Backend Framework | Spring Boot 3.2.2 |
| Web Framework | Spring MVC |
| Frontend | JSP, JSTL, HTML, CSS, JavaScript |
| Database | PostgreSQL |
| ORM | Hibernate |
| Data Access | Spring Data JPA |
| Authentication | Spring Security |
| Social Login | Google OAuth 2.0 |
| Email Service | Gmail SMTP |
| AI Framework | Spring AI 1.0.0 |
| AI Runtime | Ollama |
| AI Model | Llama 3.1 8B |
| PDF Library | OpenPDF 1.3.32 |
| Caching | Spring Cache (Simple Cache) |
| Optional Cache Integration | Redis |
| JSON Processing | Jackson |
| Build Tool | Apache Maven |
| Development Tool | Visual Studio Code |
| Version Control | Git & GitHub |

## 🏗️ System Architecture

The application follows a layered MVC architecture to maintain separation of concerns, code readability, and maintainability.

```mermaid
flowchart TD
    A[User] --> B[JSP User Interface]
    B --> C[Spring MVC Controllers]
    C --> D[Service Layer]
    D --> E[Repository Layer]
    E --> F[(PostgreSQL Database)]
    D --> G[Spring AI]
    G --> H[Ollama - Llama 3.1]
    C --> I[Spring Security]
    I --> J[Google OAuth 2.0]
    D --> K[Gmail SMTP]
    D --> L[Spring Cache]
```

## 📁 Project Structure

```text
PFM/
│
├── src/
│   ├── main/
│   │   ├── java/com/pfm/
│   │   │   ├── config/
│   │   │   ├── controller/
│   │   │   ├── dto/
│   │   │   ├── entity/
│   │   │   ├── repo/
│   │   │   ├── service/
│   │   │   ├── serviceimpl/
│   │   │   ├── specification/
│   │   │   └── PfmApplication.java
│   │   │
│   │   ├── resources/
│   │   │   └── application.properties
│   │   │
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           └── views/
│   │
│   └── test/
│
├── .mvn/
├── .gitignore
├── pom.xml
└── README.md
```

## ⚙️ Prerequisites

Before running the application, ensure the following software is installed:

- Java Development Kit (JDK) 17
- Apache Maven
- PostgreSQL
- Ollama
- Git
- Visual Studio Code or any Java-compatible IDE

## 🚀 Installation and Setup

### 1. Clone the Repository

Clone this repository using the GitHub Code button and open the project directory in your IDE.

### 2. Configure PostgreSQL

Start PostgreSQL and create a database named `pfm`.

```sql
CREATE DATABASE pfm;
```

The application uses the following database connection:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/pfm
```

Hibernate is configured to update the database schema automatically.

### 3. Configure Environment Variables

Create the following environment variables on your system.

| Variable | Description |
|----------|-------------|
| DB_USERNAME | PostgreSQL username |
| DB_PASSWORD | PostgreSQL password |
| MAIL_USERNAME | Gmail email address |
| MAIL_PASSWORD | Gmail App Password |
| GOOGLE_CLIENT_ID | Google OAuth Client ID |
| GOOGLE_CLIENT_SECRET | Google OAuth Client Secret |

Restart your IDE after configuring the environment variables.

Never commit actual passwords, API keys, or client secrets to the repository.

### 4. Configure Google OAuth 2.0

- Open Google Cloud Console.
- Create or select a Google Cloud project.
- Configure the OAuth consent screen.
- Create OAuth 2.0 Web Application credentials.
- Add the following authorized redirect URI for the default local configuration:

```text
http://localhost:8080/login/oauth2/code/google
```

- Configure the generated Client ID and Client Secret as environment variables.

### 5. Configure Gmail SMTP

- Enable two-step verification for your Google account.
- Generate a Gmail App Password.
- Configure the email address and App Password using the environment variables.

SMTP configuration:

```text
Host: smtp.gmail.com
Port: 587
Security: STARTTLS
```

### 6. Configure Ollama AI

Install Ollama from:

https://ollama.com/

Download the required AI model:

```bash
ollama pull llama3.1:8b
```

Ensure the Ollama service is running. If it is not already running, use:

```bash
ollama serve
```

The application connects to:

```text
http://localhost:11434
```

### 7. Run the Application

Open the terminal inside the project directory.

```bash
mvn clean install
```

Start the application:

```bash
mvn spring-boot:run
```

### 8. Access the Application

Open your browser and visit:

```text
http://localhost:8080
```


## 📸 Application Screenshots

### 1. Login Page
![Login Page](screenshots/Login.png)

### 2. User Registration
![Registration Page](screenshots/Register.png)

### 3. Forgot Password
![Forgot Password](screenshots/Forgot-password.png)

### 4. OTP Verification
![OTP Verification](screenshots/Otp-verification.png)

### 5. Financial Dashboard
![Financial Dashboard](screenshots/Dashboard.png)

### 6. Transaction Management
![Transaction Management](screenshots/Transaction.png)

### 7. Add Transaction
![Add Transaction](screenshots/Add-transaction.png)

### 8. Category Management
![Category Management](screenshots/Categories.png)

### 9. Budget Management
![Budget Management](screenshots/Budget.png)

### 10. Financial Reports
![Financial Reports](screenshots/Reports.png)

### 11. AI Finance Assistant
<p align="center">
  <img src="screenshots/AI-assistant.png" width="350" alt="AI Finance Assistant">
</p>

---

## 📄 Sample Generated Report

The application allows users to generate and download
transaction reports in PDF format.

[📥 View Sample Transactions Report](sample-reports/transactions_report.pdf)

---

## 🧪 Testing

The following application workflows have been manually tested during development:

- User authentication
- Google OAuth login
- Email OTP verification
- Password reset
- Database connectivity
- Income and expense management
- Dashboard visualization
- Budget management
- AI Assistant functionality

## 🔒 Security Practices

- Sensitive credentials are managed through environment variables.
- Spring Security is used for authentication.
- Google OAuth 2.0 supports social login.
- Email OTP verification supports password recovery.
- Sensitive files and generated build files are excluded using `.gitignore`.
- AI processing is performed using a locally hosted Ollama model.

## 🔮 Future Enhancements

- Mobile application integration
- Recurring transaction management
- Savings goal tracking
- Advanced financial analytics
- AI-based expense prediction
- Multi-currency support
- Automated monthly financial reports
- Cloud deployment
- Redis-based distributed caching
- Dark mode support

## 🎓 Learning Outcomes

This project demonstrates practical knowledge of:

- Full-stack Java web development
- Spring Boot and Spring MVC
- Layered software architecture
- Relational database management
- Authentication and authorization
- OAuth 2.0 integration
- Email-based OTP verification
- AI model integration
- Financial data visualization
- PDF report generation
- Secure application configuration

## 👩‍💻 Developer

Developed as a full-stack software development portfolio project demonstrating Java, Spring Boot, PostgreSQL, secure authentication, and artificial intelligence integration.

## ⭐ Support

If you find this project useful, consider giving the repository a star.

---

**Personal Finance Manager — Manage Smarter, Spend Better, Plan Ahead.**
