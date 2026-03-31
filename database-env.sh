# OpenCode Database Configuration Environment Variables
# Copy this file to .env or add these variables to your shell profile

# PostgreSQL Configuration
export OPENCODE_POSTGRES_HOST="localhost"
export OPENCODE_POSTGRES_PORT="5432"
export OPENCODE_POSTGRES_DATABASE="your_database_name"
export OPENCODE_POSTGRES_USER="your_username"
export OPENCODE_POSTGRES_PASSWORD="your_password"

# SQLite Configuration  
export OPENCODE_SQLITE_DATABASE="./example.db"

# Instructions:
# 1. Replace the example values above with your actual database connection details
# 2. For PostgreSQL: Update host, port, database, user, and password
# 3. For SQLite: Update the database file path (relative or absolute)
# 4. Source this file: source database-env.sh
# 5. Or add these exports to your ~/.bashrc, ~/.zshrc, or ~/.profile

# Security Notes:
# - Never commit real credentials to version control
# - Consider using a .env file (add to .gitignore)
# - For production, use secure credential management systems