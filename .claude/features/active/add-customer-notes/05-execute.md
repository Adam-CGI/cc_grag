# Generated to mimic Kiro-style spec-driven development: specs → code/tests/docs

# Execute

## Purpose
Provide runnable commands for testing, deployment, and verification of feature implementation.

## Unit Tests

```bash
# Run specific test file
pytest tests/unit/test_order_notes.py -v

# Run with coverage
pytest tests/unit/test_order_notes.py --cov=src.services.order_notes --cov-report=term-missing

# Node/JavaScript example
npm test -- tests/orders/notes.test.js --coverage
```

## Integration Tests

```bash
# Run integration test suite
pytest tests/integration/test_notes_api.py -v

# Run with test database
DATABASE_URL=postgresql://test:test@localhost:5433/test_db pytest tests/integration/

# Node example
npm test -- tests/integration/notes-api.integration.test.js
```

## Database Migration

```bash
# Apply migration (PostgreSQL)
psql -U appuser -d production -f migrations/001_create_order_notes.sql

# Alembic (Python)
alembic upgrade head

# Knex (Node)
npx knex migrate:latest

# Verify migration
psql -U appuser -d production -c "\d order_notes"
```

## Smoke Tests

### Create Note
```bash
curl -X POST http://localhost:8000/api/v1/orders/ORD-12345/notes \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer eyJhbGc..." \
  -d '{
    "content": "Customer requested gift wrapping and expedited shipping."
  }'

# Expected Response: 201 Created
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "order_id": "ORD-12345",
  "content": "Customer requested gift wrapping...",
  "author_id": "agent-001",
  "author_name": "Jane Doe",
  "created_at": "2025-01-21T15:45:30Z"
}
```

### List Notes
```bash
curl http://localhost:8000/api/v1/orders/ORD-12345/notes \
  -H "Authorization: Bearer eyJhbGc..."

# Expected Response: 200 OK
{
  "notes": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "content": "Customer requested gift wrapping...",
      "author_name": "Jane Doe",
      "created_at": "2025-01-21T15:45:30Z"
    }
  ],
  "total": 1
}
```

## Rollback Steps

```bash
# Rollback migration (Alembic)
alembic downgrade -1

# Rollback migration (PostgreSQL)
psql -U appuser -d production -f migrations/001_rollback_order_notes.sql

# Verify rollback
psql -U appuser -d production -c "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'order_notes');"
```
