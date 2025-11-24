# Source Code

This directory contains the main application source code.

## Structure

Organise code following clean architecture principles:

```
src/
├── domain/          # Core business logic (pure functions, domain models)
├── application/     # Use cases and orchestration
├── infrastructure/  # Database, external services, file I/O, cloud clients
├── api/            # REST API endpoints, request/response models
└── cli/            # Command-line interface
```

## Guidelines

- All production code goes here
- Follow the layered architecture defined in `.claude/CLAUDE.md`
- Use type hints for all functions and classes
- Write NumPy-style docstrings for public APIs
- Keep modules focused on single responsibilities
