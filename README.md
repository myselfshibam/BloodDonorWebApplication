# 🩸 Blood Donor Web Application

A Java web application that connects people who need blood with donors in their district. It covers all 23 districts of West Bengal and is built with JSP, Servlets, JDBC and MySQL.

![Java](https://img.shields.io/badge/Java-25-orange)
![Servlet](https://img.shields.io/badge/Servlet-4.0-blue)
![Tomcat](https://img.shields.io/badge/Apache%20Tomcat-9.0-yellow)
![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1)

> **Note:** This is a learning project. It is not safe to deploy publicly or to use with real personal data. See [Security](#-security).

## 📑 Contents

- [Features](#-features)
- [How it works](#-how-it-works)
- [Tech stack](#-tech-stack)
- [Project structure](#-project-structure)
- [Getting started](#-getting-started)
- [Usage](#-usage)
- [Known limitations](#-known-limitations)
- [Security](#-security)
- [Roadmap](#-roadmap)
- [Contributing](#-contributing)
- [Author](#-author)

## ✨ Features

- **Account registration and login** with email and password
- **Donor dashboard** showing your profile and blood group
- **Donor candidate listing** to make yourself searchable
- **Donor search** by blood group and district
- **Direct requests** to a specific donor from the dashboard
- **Request inbox** showing requests sent to you and their status
- **Public blood request** form on the home page

Supported groups: `A+` `A-` `B+` `B-` `AB+` `AB-` `O+` `O-` and Golden Blood (Rh-null).

## 🔄 How it works

```mermaid
flowchart LR
    R[register.jsp] --> RS[RegisterDonorServlet] --> T1[(registerdonor)]
    L[login.jsp] --> D[personalinfo.jsp<br/>Dashboard]
    T1 --> D
    D --> C[donorcandidate.jsp] --> DS[donorservlet] --> T2[(DonorCandidate)]
    D --> S[Search / Send request]
    T2 --> S
    S --> T3[(sendrequest)]
    T3 --> I[seerequestmassage.jsp<br/>Inbox]
```

Registering an account and becoming searchable are **two separate steps**. A new user appears in search results only after submitting the **Donor Candidate** form. To receive requests in the inbox, use the same email in both forms.

## 🛠 Tech stack

| Layer | Technology |
|---|---|
| Frontend | JSP, HTML, CSS, JavaScript, Font Awesome |
| Backend | Java Servlets (`javax.servlet`), JDBC |
| Database | MySQL 8 |
| Server | Apache Tomcat 9 |
| IDE | Eclipse (Dynamic Web Project) |

## 📁 Project structure

```text
BloodDonorWebApplication/
└── src/main/
    ├── java/
    │   ├── RegisterDonorServlet.java    # Creates donor accounts
    │   ├── donorservlet.java            # Adds searchable donor candidates
    │   ├── BloodRequestServlet.java     # Saves public blood requests
    │   ├── LoginServlet.java            # Not used by the current UI
    │   ├── CreateAccountServlet.java    # Placeholder
    │   ├── SearchDonorServlet.java      # Placeholder
    │   └── UpdateStatusServlet.java     # Placeholder
    └── webapp/
        ├── index.jsp                    # Home: search and request blood
        ├── login.jsp                    # Login (welcome page)
        ├── register.jsp                 # Account registration
        ├── personalinfo.jsp             # Dashboard
        ├── donorcandidate.jsp           # Donor candidate form
        ├── searchwork.jsp               # Dashboard search form
        ├── search.jsp                   # Search results
        ├── sendrequestwork.jsp          # Find a donor to contact
        ├── sendrequest.jsp              # Results with "Send Request"
        ├── sendrequestmassage.jsp       # Saves the request
        ├── seerequestmassage.jsp        # Request inbox
        └── WEB-INF/
            ├── web.xml
            └── lib/                     # MySQL Connector/J 8.4.0
```

## 🚀 Getting started

### Prerequisites

- JDK 25 (the version the Eclipse project targets)
- Apache Tomcat **9.0**. Tomcat 10 and later will not work, because the code uses `javax.servlet` rather than `jakarta.servlet`.
- MySQL 8.x
- Eclipse IDE for Enterprise Java and Web Developers (recommended)

### 1. Clone the repository

```bash
git clone https://github.com/myselfshibam/BloodDonorWebApplication.git
```

### 2. Create the database

The repository has no SQL file, so this schema is derived from the queries in the code.

```sql
CREATE DATABASE BloodDonorWebApplication;
USE BloodDonorWebApplication;

CREATE TABLE registerdonor (
    Fullname        VARCHAR(100) NOT NULL,
    Phone_number    VARCHAR(15)  NOT NULL,
    Aadhaar_number  VARCHAR(12)  NOT NULL,
    BloodGroup      VARCHAR(20)  NOT NULL,
    District        VARCHAR(50)  NOT NULL,
    Gender          VARCHAR(10)  NOT NULL,
    Email           VARCHAR(100) PRIMARY KEY,
    Password        VARCHAR(100) NOT NULL
);

CREATE TABLE DonorCandidate (
    FullName        VARCHAR(100) NOT NULL,
    Phone_number    VARCHAR(15)  PRIMARY KEY,
    BloodGroup      VARCHAR(20)  NOT NULL,
    District        VARCHAR(50)  NOT NULL,
    Gender          VARCHAR(10)  NOT NULL,
    Email           VARCHAR(100)
);

CREATE TABLE BloodRequest (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    BloodGroup      VARCHAR(20),
    District        VARCHAR(50),
    Phone_number    VARCHAR(15),
    Details         TEXT
);

CREATE TABLE sendrequest (
    req_id          INT PRIMARY KEY,
    sent_to         VARCHAR(100),
    sent_by         VARCHAR(100),
    request_status  VARCHAR(20) NOT NULL
);

-- Used only by LoginServlet
CREATE TABLE login (
    Username        VARCHAR(100),
    Password        VARCHAR(100)
);
```

Table names are case-sensitive on Linux, so keep them exactly as written.

### 3. Set your database credentials

The connection URL, username and password are hardcoded. Replace them with your own local values in each of these files:

- `src/main/java/`: `RegisterDonorServlet.java`, `donorservlet.java`, `BloodRequestServlet.java`, `LoginServlet.java`
- `src/main/webapp/`: `personalinfo.jsp`, `search.jsp`, `sendrequest.jsp`, `sendrequestmassage.jsp`, `seerequestmassage.jsp`, `RegisterDonor.jsp`

To list every occurrence:

```bash
grep -rn "DriverManager\|jdbc:mysql\|\"root\"" BloodDonorWebApplication/src
```

### 4. Run with Eclipse

1. Select **File → Import → Existing Projects into Workspace**.
2. Choose the inner `BloodDonorWebApplication` folder.
3. Under **Build Path → Libraries**, remove the MySQL JAR entries that point to `/Users/shibammitra/Downloads/`. The driver is already in `WEB-INF/lib`.
4. Add an Apache Tomcat 9.0 runtime and check that the JDK matches.
5. Right-click the project and select **Run As → Run on Server**.

### Or build from the command line (macOS / Linux)

Set `CATALINA_HOME` to your Tomcat 9 folder, then run these from the repository root:

```bash
cd BloodDonorWebApplication
mkdir -p build/war
cp -r src/main/webapp/. build/war/
mkdir -p build/war/WEB-INF/classes
javac -cp "$CATALINA_HOME/lib/servlet-api.jar" -d build/war/WEB-INF/classes src/main/java/*.java
jar -cf "$CATALINA_HOME/webapps/BloodDonorWebApplication.war" -C build/war .
"$CATALINA_HOME/bin/startup.sh"
```

## 💻 Usage

| Page | URL |
|---|---|
| Login | `http://localhost:8080/BloodDonorWebApplication/` |
| Home | `http://localhost:8080/BloodDonorWebApplication/index.jsp` |
| Register | `http://localhost:8080/BloodDonorWebApplication/register.jsp` |

1. Register an account.
2. Log in to open your dashboard.
3. Submit the **Donor Candidate** form so others can find you.
4. Use **Request Blood → Send Request** to search for a donor and contact them.
5. Use **Request Blood → See Request** to view requests sent to you.

## ⚠️ Known limitations

- **Update Status** on the home page is not implemented.
- Requests stay `pending`, as there is no way to approve or reject them yet.
- The home page request form does not save the blood group. The form sends `bloodGroup`, but the servlet reads `BloodGroup`.
- After a public blood request, the page shows only a plain "Served at" message.
- Account registration shows a success message before saving, so it appears even if the database insert fails.
- Request IDs are random three-digit numbers and can collide.

## 🔒 Security

Fix these before any real-world use:

- **SQL injection** in `search.jsp` and `sendrequest.jsp`. Use `PreparedStatement`.
- **Plaintext passwords.** Hash them with bcrypt or Argon2.
- **Committed database credentials.** Change that password wherever it is used, and load credentials from environment variables. Removing it from the code does not remove it from Git history.
- **Sensitive data exposure.** Passwords and Aadhaar numbers are printed to server logs, and the dashboard shows the full Aadhaar number. Collect Aadhaar only if truly needed.
- **Cross-site scripting.** Escape user input before rendering it.
- **Weak session handling.** Pages do not require login, and Logout does not end the session.

## 🗺 Roadmap

- [ ] Move database access into one shared class
- [ ] Fix the security issues above
- [ ] Implement availability status updates
- [ ] Add approve and reject actions for requests
- [ ] Merge account and donor candidate records
- [ ] Add a `schema.sql` file and a Maven build

## 🤝 Contributing

1. Fork the repository.
2. Create a branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push the branch: `git push origin feature/your-feature`
5. Open a pull request.

## 👤 Author

**Shibam** · [@myselfshibam](https://github.com/myselfshibam)

---

⭐ If this project helped you, consider giving it a star.
