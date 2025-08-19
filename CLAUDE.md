# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Neo4j-based project management system consisting of:
- A Neo4j graph database containing project management data with Gantt-like structures
- A Model Context Protocol (MCP) Neo4j server for querying the database
- A Next.js chat UI that connects to an external agent API for querying the database

## Architecture

### Database Layer
- **Neo4j 5.25** graph database with APOC plugin enabled
- Contains project management graph with Projects, Tasks, and their relationships
- Sample data includes 5 projects with detailed task dependencies and timelines
- Database initialization script: `init-scripts/create-project-graph.cypher`

### MCP Server Layer
- **MCP Neo4j Cypher Server** built with FastMCP and Neo4j Python driver
- Provides three main tools: `get_neo4j_schema`, `read_neo4j_cypher`, `write_neo4j_cypher`
- Runs on HTTP transport at `http://localhost:8001/api/mcp/`
- Connected directly to Neo4j database for real-time querying

### Frontend Layer  
- **Next.js 14** React application with TypeScript
- Uses Tailwind CSS for styling with custom Neo4j brand colors
- Single-page chat interface that communicates with an external agent API
- Real-time health checking of the agent service

### Integration
- MCP server provides direct access to Neo4j database via Model Context Protocol
- Frontend expects an external agent API running on port 8001 (configurable via AGENT_API_URL)
- Chat interface sends user queries to `/chat` endpoint and displays responses
- Agent can use MCP server to handle Neo4j queries and return formatted responses

## Development Commands

### Frontend (chat-ui)
```bash
cd chat-ui
npm install          # Install dependencies
npm run dev          # Start development server (port 3000)
npm run build        # Build for production
npm start            # Start production server
npm run lint         # Run ESLint
```

### MCP Server
```bash
# From mcp-neo4j/servers/mcp-neo4j-cypher directory
docker build -t mcp-neo4j-cypher:latest .    # Build MCP server image
```

### Docker Environment
```bash
docker-compose up -d                          # Start all services (Neo4j, MCP server, chat-ui)
docker-compose up -d neo4j                    # Start only Neo4j database
docker-compose up -d mcp-neo4j-cypher-server  # Start only MCP server
docker-compose down                           # Stop all services
```

## Key Configuration

### Neo4j Database
- **HTTP Port**: 7474 (Neo4j Browser)
- **Bolt Port**: 7687 (Database connections)
- **Credentials**: neo4j/password123
- **Plugins**: APOC enabled with unrestricted procedures

### MCP Server Environment
- **MCP Server Port**: 8001 (mapped from container port 8000)
- **MCP Endpoint**: http://localhost:8001/api/mcp/
- **Transport**: HTTP (for Docker deployment)
- **Tools Available**: get_neo4j_schema, read_neo4j_cypher, write_neo4j_cypher

### Frontend Environment
- `AGENT_API_URL`: URL of the external agent service (default: http://localhost:8001 in Docker, http://localhost:8000 for development)
- `NEXT_PUBLIC_AGENT_API_URL`: Public environment variable for client-side API calls

## Database Schema

The Neo4j database contains:
- **Project** nodes with id, name, description
- **Task** nodes with id, name, description, start_date, end_date  
- **Relationships**: 
  - `HAS_TASK` (Project → Task)
  - `PRECEDES`/`FOLLOWS` (Task → Task for dependencies)

## External Dependencies

This frontend requires an external agent service that:
- Provides `/health` endpoint returning `{"status": "healthy"}`
- Provides `/chat` endpoint accepting `{"message": string, "conversation_id": string}`
- Returns `{"response": string, "conversation_id": string, "tools_used": string[]}`

## MCP Server Tools

The integrated MCP Neo4j server provides these tools:
- **get_neo4j_schema**: Retrieve database schema using APOC plugin
- **read_neo4j_cypher**: Execute read-only Cypher queries (MATCH statements)
- **write_neo4j_cypher**: Execute write Cypher queries (CREATE, UPDATE, DELETE)

## File Structure

```
├── docker-compose.yml          # Multi-service Docker configuration
├── init-scripts/               # Database initialization
│   └── create-project-graph.cypher
├── mcp-neo4j/                  # MCP Neo4j server (cloned repository)
│   └── servers/mcp-neo4j-cypher/
│       ├── src/                # MCP server source code
│       ├── Dockerfile          # MCP server container build
│       └── pyproject.toml      # Python dependencies
└── chat-ui/                    # Next.js frontend application
    ├── src/app/                # Next.js app router pages
    │   ├── page.tsx           # Main chat interface
    │   ├── layout.tsx         # App layout with header
    │   └── globals.css        # Global styles and chat components
    ├── Dockerfile             # Frontend container build
    ├── package.json           # Dependencies and scripts
    └── tailwind.config.js     # Tailwind configuration with Neo4j colors
```