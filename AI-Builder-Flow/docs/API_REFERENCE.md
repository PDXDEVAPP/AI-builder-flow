# API Reference

## Base URL

```
http://localhost:8000
```

## Endpoints

### Health Check

```http
GET /health
```

**Response:**
```json
{
  "status": "healthy",
  "version": "2.0.0",
  "timestamp": "2025-01-19T10:30:00Z"
}
```

### List Available Models

```http
GET /api/models
```

**Response:**
```json
{
  "models": [
    {
      "provider": "openai",
      "model_id": "gpt-4",
      "cost": 0.03,
      "speed": 2,
      "local": false
    }
  ]
}
```

### Execute Workflow

```http
POST /api/workflows/execute
```

**Request:**
```json
{
  "workflow": {
    "name": "My Workflow",
    "nodes": [...],
    "connections": [...]
  }
}
```

**Response:**
```json
{
  "execution_id": "uuid",
  "result": {
    "status": "completed",
    "outputs": {...},
    "execution_stats": {
      "total_cost": 0.045,
      "total_time_ms": 2500
    }
  }
}
```

### WebSocket

```
ws://localhost:8000/ws/{client_id}
```

**Send:**
```json
{
  "command": "execute",
  "workflow": {...}
}
```

**Receive:**
```json
{
  "type": "node_complete",
  "node_id": "llm_1",
  "result": {...}
}
```

## Interactive Documentation

Visit http://localhost:8000/docs for interactive API documentation with Try It Out functionality.
