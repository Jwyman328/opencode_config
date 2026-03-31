# OpenCode Database MCP Setup - Quick Reference

## ✅ Implementation Complete

### What was implemented:
1. **PostgreSQL MCP Server** - Using Google MCP Toolbox with `--prebuilt=postgres`
2. **SQLite MCP Server** - Using Google MCP Toolbox with `--prebuilt=sqlite`  
3. **Specialized Agents**:
   - `postgres-assistant` - PostgreSQL database operations expert
   - `sqlite-assistant` - SQLite database operations expert
4. **Secure Configuration** - Using environment variables for database credentials
5. **Token Efficiency Controls** - Hard limits and cost-conscious query patterns

### Files Created/Modified:
- ✅ `/prompts/postgres-assistant.txt` - PostgreSQL agent prompt
- ✅ `/prompts/sqlite-assistant.txt` - SQLite agent prompt  
- ✅ `opencode.jsonc` - Updated with new MCP servers and agents
- ✅ `database-env.sh` - Environment variable template
- ✅ `example.db` - Sample SQLite database with test data

## Next Steps - Environment Setup

### 1. Set up Environment Variables

For **PostgreSQL**, set these environment variables:
```bash
export OPENCODE_POSTGRES_HOST="localhost"
export OPENCODE_POSTGRES_PORT="5432"
export OPENCODE_POSTGRES_DATABASE="your_database_name"
export OPENCODE_POSTGRES_USER="your_username"  
export OPENCODE_POSTGRES_PASSWORD="your_password"
```

For **SQLite**, set this environment variable:
```bash
export OPENCODE_SQLITE_DATABASE="./example.db"
```

### 2. Options for Setting Environment Variables:

**Option A: Use the provided template**
```bash
# Edit database-env.sh with your real values, then:
source database-env.sh
```

**Option B: Add to your shell profile**
```bash
# Add exports to ~/.bashrc, ~/.zshrc, or ~/.profile
echo 'export OPENCODE_SQLITE_DATABASE="./example.db"' >> ~/.zshrc
```

**Option C: Create a .env file** (recommended for development)
```bash
# Create .env file in /Users/jwyman/.config/opencode/
# Add environment variables there
# Make sure to add .env to .gitignore if using version control
```

### 3. Test the Configuration

After setting environment variables:

1. **Restart OpenCode** to load the new configuration
2. **Test SQLite**: Try using the `sqlite-assistant` agent with the sample database
3. **Test PostgreSQL**: Once you have a PostgreSQL connection, try the `postgres-assistant` agent

## Available Tools

### PostgreSQL Tools (via `postgres-assistant` agent):
- `postgres-sql` - Execute SQL queries
- `postgres-execute-sql` - Execute SQL with detailed results  
- `postgres-list-tables` - List all tables
- `postgres-list-schemas` - List all schemas
- `postgres-list-indexes` - List database indexes
- `postgres-database-overview` - Get comprehensive database overview
- Plus 15+ additional PostgreSQL-specific tools

### SQLite Tools (via `sqlite-assistant` agent):
- `sqlite-sql` - Execute SQL queries
- `sqlite-execute-sql` - Execute SQL with detailed results
- Plus additional SQLite-specific functionality

## Usage Examples

### Using the SQLite Assistant (Token-Efficient):
```
Ask the sqlite-assistant agent:
"Show me the structure of the example database"
"What are the summary statistics for the users table?"
"Help me understand the relationships between tables"
"Can I see 5 sample users?" (agent will show schema first, then ask permission)
```

### Using the PostgreSQL Assistant (Token-Efficient):
```  
Ask the postgres-assistant agent:
"Show me all tables and their structures in the database"
"What are the aggregate statistics for the orders table?"
"Analyze the performance characteristics of this query"
"Help me create an optimized index strategy"
```

### Example Agent Responses:
Both agents will follow this pattern:
1. **Schema Analysis**: Show table structure first
2. **Summary Statistics**: Provide counts, ranges, key metrics
3. **Permission Request**: "Would you like to see 5 sample rows?"
4. **Efficient Query**: Small result sets with explanations
5. **Cost Notice**: "Keeping results small for cost efficiency"

## Security & Token Efficiency Features

✅ **Environment Variables** - No hardcoded credentials
✅ **Local Execution** - No data transmitted externally  
✅ **Agent Isolation** - Each agent only has access to its database tools
✅ **Permission Controls** - Agents cannot execute bash commands
✅ **Token Cost Control** - Hard limits prevent expensive queries
✅ **Efficient Query Patterns** - Schema-first, aggregation-focused approach

### Token Management Features:
- **Hard Row Limits**: Maximum 10 rows of data, default 5 rows
- **Schema-First Approach**: Always show structure before data
- **Aggregation Preference**: COUNT/SUM/AVG over raw data dumps
- **Permission Requests**: Agents ask before showing sample data
- **Cost Transparency**: Agents explain when limiting results for efficiency
- **Query Pattern Guidance**: Efficient alternatives to expensive operations

## Troubleshooting

### Common Issues:
1. **Environment variables not set**: Make sure to set the required environment variables
2. **Database connection fails**: Verify your PostgreSQL server is running and credentials are correct
3. **SQLite file not found**: Check the path in OPENCODE_SQLITE_DATABASE environment variable
4. **Tools not available**: Restart OpenCode after configuration changes

### Getting Help:
- Use the specific assistant agents for database-related questions
- Check the prompt files in `/prompts/` to understand each agent's capabilities
- Review the environment variable template in `database-env.sh`