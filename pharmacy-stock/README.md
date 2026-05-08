# Pharmacy Stock — JEE Web Application

A pharmacy stock management system built with **Java EE (Jakarta EE 5)**, **Maven**, **Servlets/JSP/JSTL**, and **PostgreSQL**. Runs on **Apache Tomcat 10**.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Runtime | Java 21 / Jakarta EE 5 |
| Web Container | Apache Tomcat 10 |
| Build | Maven (WAR packaging) |
| Database | PostgreSQL 18 |
| DB Migrations | Custom `MigrationRunner` (servlet context listener) |
| Config | `dotenv-java` — reads `.env` file |
| Views | JSP + JSTL 2.0 + EL |
| CSS Framework | Bootstrap 5 (CDN) |

---

## Project Architecture (MVC)

```
src/main/
├── java/ma/pharmacy/
│   ├── model/          # Plain Java beans (Medicine, Supplier, Category, User, StockMovement)
│   ├── dao/            # JDBC data access (DBConnection + one DAO per entity)
│   ├── service/        # Business logic layer (one Service per entity)
│   ├── servlet/        # Controllers — one Servlet per resource (@WebServlet)
│   ├── filter/         # AuthFilter (session guard) + LoggerFilter (request logger)
│   └── listener/       # ActiveUsersListener (HttpSessionListener) + MigrationRunner
├── resources/
│   └── db/migrations/  # SQL migration files (V1__create_schema.sql, V2__seed_data.sql)
└── webapp/
    ├── index.jsp        # Redirects → /login
    └── WEB-INF/
        ├── web.xml
        └── views/       # JSP views organised by feature
            ├── layout/  # header.jsp, navbar.jsp (shared)
            ├── auth/    # login.jsp
            ├── dashboard/
            ├── medicine/
            ├── supplier/
            ├── stock/
            ├── user/
            └── error/   # 403.jsp, 404.jsp
```

---

## Available Endpoints

All endpoints are relative to the context root `/pharmacy-stock-1.0`.

### Authentication
| Method | URL | Description |
|---|---|---|
| GET | `/login` | Show login form |
| POST | `/login` | Authenticate user, create session |
| GET | `/login?action=logout` | Destroy session, redirect to login |

### Dashboard
| Method | URL | Description |
|---|---|---|
| GET | `/dashboard` | Overview: stock stats, low-stock alerts, expiring medicines, active users |

### Medicines
| Method | URL | Description |
|---|---|---|
| GET | `/medicines` | List all medicines |
| GET | `/medicines?q=keyword` | Search medicines by keyword |
| GET | `/medicines?action=new` | Show add form |
| GET | `/medicines?action=edit&id={id}` | Show edit form |
| POST | `/medicines` | Create new medicine |
| POST | `/medicines?action=update` | Update existing medicine |
| GET | `/medicines?action=delete&id={id}` | Delete medicine |

### Suppliers
| Method | URL | Description |
|---|---|---|
| GET | `/suppliers` | List all suppliers |
| GET | `/suppliers?q=keyword` | Search suppliers by keyword |
| GET | `/suppliers?action=new` | Show add form |
| GET | `/suppliers?action=edit&id={id}` | Show edit form |
| POST | `/suppliers` | Create new supplier |
| POST | `/suppliers?action=update` | Update existing supplier |
| GET | `/suppliers?action=delete&id={id}` | Delete supplier |

### Stock Movements
| Method | URL | Description |
|---|---|---|
| GET | `/stock` | List all stock movements |
| GET | `/stock?action=in` | Show "Stock In" form |
| GET | `/stock?action=out` | Show "Stock Out" form |
| POST | `/stock` | Record a stock movement (in/out) |

### Users _(ADMIN only)_
| Method | URL | Description |
|---|---|---|
| GET | `/users` | List all users |
| GET | `/users?action=new` | Show add user form |
| POST | `/users` | Create new user |
| POST | `/users` (action=changePassword) | Change a user's password |
| GET | `/users?action=delete&id={id}` | Delete user (cannot delete self) |

---

## Filters & Listeners

| Component | Type | Purpose |
|---|---|---|
| `AuthFilter` | `@WebFilter("/*")` | Redirects unauthenticated requests to `/login` |
| `LoggerFilter` | `@WebFilter("/*")` | Logs every request to `logs/pharmacy_app.log` |
| `ActiveUsersListener` | `HttpSessionListener` | Tracks active session count in application scope |
| `MigrationRunner` | `ServletContextListener` | Runs pending SQL migrations on app startup |

**Log format:**
```
[2026-05-08 20:31:00] USER=admin | ACTION=POST | URL=/pharmacy-stock-1.0/medicines | IP=0:0:0:0:0:0:0:1
```
Log file: `<project-root>/logs/pharmacy_app.log`

---

## Database Schema

| Table | Description |
|---|---|
| `categories` | Medicine categories |
| `suppliers` | Supplier companies |
| `medicines` | Medicine catalogue with stock levels |
| `users` | Application users (roles: `ADMIN`, `STAFF`) |
| `stock_movements` | Audit trail of all stock in/out operations |
| `schema_migrations` | Tracks applied migration versions |

---

## Setup & Run

### Prerequisites
- Java 21
- Maven 3.x
- PostgreSQL running on `localhost:5432`
- Tomcat 10 at `~/tomcat10`
- PostgreSQL JDBC driver in `~/tomcat10/lib/` (see below)

### 1. Database
```bash
psql -U postgres -c "CREATE USER pharmacy_user WITH PASSWORD 'Pharmacy@2026';"
psql -U postgres -c "CREATE DATABASE pharmacy_db OWNER pharmacy_user;"
```

### 2. JDBC Driver in Tomcat lib
```bash
cp ~/.m2/repository/org/postgresql/postgresql/42.7.3/postgresql-42.7.3.jar ~/tomcat10/lib/
```

### 3. Environment file
Create `pharmacy-stock/.env`:
```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=pharmacy_db
DB_USER=pharmacy_user
DB_PASSWORD=Pharmacy@2026
```

### 4. Build & Deploy (via Makefile)
```bash
make deploy   # build WAR + copy to Tomcat
make start    # start Tomcat with app.env.dir set
```

Open: [http://localhost:8080/pharmacy-stock-1.0/](http://localhost:8080/pharmacy-stock-1.0/)  
Default credentials: `admin` / `admin123`

### Other Makefile commands
```bash
make restart      # full redeploy cycle
make stop         # stop Tomcat
make logs         # tail app log
make tomcat-logs  # tail catalina.out
make db-status    # check PostgreSQL connectivity
make clean        # remove build artifacts
```
