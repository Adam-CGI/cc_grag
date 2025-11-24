# Generated to mimic Kiro-style spec-driven development: specs → code/tests/docs

# Design

## Purpose
Define technical architecture, data models, API contracts, and security considerations.

## Data Model

```yaml
OrderNote:
  table: order_notes
  fields:
    - name: id
      type: UUID
      primary_key: true
      default: gen_random_uuid()
    - name: order_id
      type: VARCHAR(50)
      indexed: true
      foreign_key: orders.id
    - name: content
      type: TEXT
      max_length: 2000
      required: true
    - name: author_id
      type: VARCHAR(50)
      indexed: true
      foreign_key: users.id
    - name: author_name
      type: VARCHAR(255)
      required: true
    - name: created_at
      type: TIMESTAMP
      default: CURRENT_TIMESTAMP
      indexed: true
  indexes:
    - order_id_created_at_idx: [order_id, created_at DESC]
    - author_id_idx: [author_id]
```

## API Endpoints

### Create Note
```
POST /orders/{order_id}/notes
Authorization: Bearer {token}
Content-Type: application/json

Body:
{
  "content": "Customer requested expedited shipping for urgent delivery."
}

Response: 201 Created
{
  "id": "note-uuid-123",
  "order_id": "ORD-456",
  "content": "Customer requested expedited shipping...",
  "author_id": "agent-789",
  "author_name": "Jane Smith",
  "created_at": "2025-01-21T14:30:00Z"
}
```

### List Notes
```
GET /orders/{order_id}/notes
Authorization: Bearer {token}

Response: 200 OK
{
  "notes": [
    {
      "id": "note-uuid-123",
      "content": "...",
      "author_name": "Jane Smith",
      "created_at": "2025-01-21T14:30:00Z"
    }
  ]
}
```

## Sequence Diagram

```
Agent -> API: POST /orders/ORD-456/notes
API -> Auth: Validate token
Auth -> API: Token valid, user=agent-789
API -> DB: INSERT order_note
DB -> API: Note created, id=note-123
API -> Agent: 201 Created {note details}
```

## Security Considerations

- **Authentication**: Require valid JWT bearer token for all endpoints
- **Authorisation**: Verify user has `support_agent` role and access to specified order
- **Input validation**: Sanitise content, enforce 2000 char limit, prevent XSS
- **Rate limiting**: Max 100 notes per agent per hour to prevent abuse
- **Audit logging**: Log all note creation events with IP, timestamp, user
