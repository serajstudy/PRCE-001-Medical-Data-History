

# PRCE-001: Medical Data History (SQL Project)

## Step 1: Folder & File Setup
1. Open Git Bash inside your workspace folder and create the project files:
   ```bash
   mkdir PRCE-001-Medical-Data-History
   cd PRCE-001-Medical-Data-History
   touch 1_setup_database.sql 2_problem_queries.sql README.md .env .gitignore
   code .
   ```

## Step 2: Pull Docker Image & Start MySQL Container
1. Ensure **Docker Desktop** is running.
2. Pull the official MySQL image:
   ```bash
   docker pull mysql:latest
   ```
3. Run the container locally on port `3308` (replace `<YOUR_LOCAL_PASSWORD>` with your chosen password in `.env`):
   ```bash
   docker run --name mysql-medical -e MYSQL_ROOT_PASSWORD=<YOUR_LOCAL_PASSWORD> -e MYSQL_DATABASE=medical_db -p 3308:3306 -d mysql:latest
   ```
4. Useful Docker management commands:
   - Check running containers: `docker ps`
   - Stop container: `docker stop mysql-medical`
   - Start container: `docker start mysql-medical`

## Step 3: Connect VS Code to SQL Database
1. Install the **Database Client** extension (by Weijan Chen) in VS Code.
2. Open the Database panel (`Ctrl + Shift + P` -> `Database: Focus on Database View`) and click **`+` (Create Connection)** -> **MySQL**.
3. Enter your connection details stored privately in your local `.env` file:
   - **Cloud Training DB:** Host `<CLOUD_DB_HOST>` | Port `3306` | User `<CLOUD_DB_USER>` | DB `project_medical_data_history`
   - **Local Docker DB:** Host `127.0.0.1` | Port `3308` | User `root` | DB `medical_db`

## Step 4: How to Run Queries in VS Code
- **Run 1 query:** Click **`▷ Run`** right above the query (or highlight it and press `Ctrl + Enter`).
- **Run all queries at once:** Click the green **`▷` Play** button at the top-right corner (`Ctrl + Shift + Enter`).

## Step 5: Troubleshooting Query #5 (`UPDATE` Issue)
- **Error 1 (`UPDATE command denied`):** Shared training servers restrict `UPDATE` permissions. Run `1_setup_database.sql` on your **Local Docker DB (`port 3308`)** and execute Query #5 there instead.
- **Error 2 (`Safe Update Mode`):** MySQL blocks `UPDATE` statements without a Primary Key in `WHERE`. Wrap the query with `SET SQL_SAFE_UPDATES = 0;` before and `SET SQL_SAFE_UPDATES = 1;` after.
