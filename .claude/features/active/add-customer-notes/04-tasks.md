# Generated to mimic Kiro-style spec-driven development: specs → code/tests/docs

# Tasks

## Purpose
Break down feature into concrete, assignable tasks with estimates and dependencies.

## Task Template

```yaml
id: string
title: string
description: string
owner: string
estimate_hours: number
dependencies: [task-ids]
status: todo|in_progress|done|blocked
```

## Implementation Tasks

### TASK-001: Database Migration
```yaml
id: TASK-001
title: Create order_notes table migration
description: Write and test database migration to create order_notes table with fields (id, order_id, content, author_id, author_name, created_at) and indexes
owner: backend-team
estimate_hours: 2
dependencies: []
status: todo
```

### TASK-002: API Endpoint Implementation
```yaml
id: TASK-002
title: Implement POST /orders/:id/notes endpoint
description: Create REST endpoint for note creation with authentication, validation, and error handling
owner: backend-team
estimate_hours: 4
dependencies: [TASK-001]
status: todo
```

### TASK-003: Backend Service Layer
```yaml
id: TASK-003
title: Implement OrderNotesService with business logic
description: Create service layer handling note creation, validation, authorisation checks, and audit logging
owner: backend-team
estimate_hours: 3
dependencies: [TASK-002]
status: todo
```

### TASK-004: Unit Tests
```yaml
id: TASK-004
title: Write comprehensive unit tests for notes functionality
description: Test all acceptance criteria including validation, permissions, error cases, and edge conditions
owner: backend-team
estimate_hours: 4
dependencies: [TASK-003]
status: todo
```

### TASK-005: Integration Tests
```yaml
id: TASK-005
title: Write integration tests for notes API endpoints
description: End-to-end tests covering authentication flow, database operations, and API responses
owner: qa-team
estimate_hours: 3
dependencies: [TASK-004]
status: todo
```

### TASK-006: API Documentation
```yaml
id: TASK-006
title: Update API documentation with notes endpoints
description: Document request/response schemas, authentication requirements, error codes in OpenAPI spec
owner: backend-team
estimate_hours: 1
dependencies: [TASK-002]
status: todo
```

## Agent Checklist for Code Generation

- [ ] Generate migration file with rollback capability
- [ ] Implement API routes with proper middleware (auth, validation, error handling)
- [ ] Create service layer following repository pattern
- [ ] Write unit tests achieving >80% coverage
- [ ] Write integration tests covering all AC items
- [ ] Update OpenAPI/Swagger documentation
- [ ] Add logging and monitoring instrumentation
- [ ] Perform security review (SQL injection, XSS, authorisation)
