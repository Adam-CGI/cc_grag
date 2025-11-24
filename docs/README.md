# Documentation

This directory contains project documentation.

## Purpose

- Architecture decision records (ADRs)
- API documentation
- User guides and tutorials
- Development guides
- Deployment documentation

## Structure

```
docs/
├── adr/              # Architecture Decision Records
├── api/              # API documentation
├── guides/           # User and developer guides
└── deployment/       # Deployment and infrastructure docs
```

## Guidelines

- Use markdown for all documentation
- Keep documentation close to the code it describes
- Update documentation when code changes
- Consider using documentation generators:
  - Sphinx for Python projects
  - MkDocs for markdown-based docs
- Include diagrams where helpful (mermaid, draw.io)

## Architecture Decision Records

Use ADRs to document significant architectural decisions:

```
docs/adr/
├── 0001-use-postgresql-for-database.md
├── 0002-adopt-clean-architecture.md
└── 0003-use-fastapi-for-rest-api.md
```
