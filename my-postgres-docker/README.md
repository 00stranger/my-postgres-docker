Dockerized PostgreSQL — Practice Project
A simple project to practice Docker Compose, YAML configuration, and SQL queries with a PostgreSQL database.

📁 Project Structure
my-postgres-docker/
├── docker-compose.yml          # Defines the DB and Adminer services
├── .env                        # DB credentials (not committed to git)
├── .gitignore
├── README.md
├── sql/
│   ├── init.sql                # Creates tables, seeds data, and a view
│   └── queries.sql             # Practice SQL queries
└── .github/
    └── workflows/
        └── validate.yml        # GitHub Actions CI check

🚀 Getting Started
Prerequisites

Docker Desktop installed and running

1. Clone the repo
bashgit clone https://github.com/YOUR_USERNAME/my-postgres-docker.git
cd my-postgres-docker
2. Create your .env file
bashcp .env.example .env
# Edit .env with your own values if you like
3. Start the services
bashdocker compose up -d
This will:

Start a PostgreSQL 15 container
Auto-run sql/init.sql to create tables and seed data
Start Adminer (a DB browser UI)

4. Open Adminer (DB browser)
Go to http://localhost:8080 and log in:
FieldValueSystemPostgreSQLServerdbUsernameadminPasswordsecret123Databaseshopdb
5. Run queries via terminal (optional)
bashdocker compose exec db psql -U admin -d shopdb
Then paste any query from sql/queries.sql.
6. Stop the services
bashdocker compose down
# To also delete the stored data:
docker compose down -v

Database Schema
customers — stores customer info
products — product catalog with price and stock
orders — links customers to products with quantity
order_summary — a view joining all three tables

Practice Queries
See sql/queries.sql for 8 queries covering:

Basic SELECT and filtering
ORDER BY and GROUP BY
Aggregations (SUM, COUNT)
Joining tables via a view


CI with GitHub Actions
On every push to main, GitHub Actions:

Spins up the Docker services
Validates the docker-compose.yml syntax
Runs a test query against the live DB
Tears everything down

