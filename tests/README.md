# Tests

This directory contains all test files for the project.

## Structure

Mirror the source code structure:

```
tests/
├── unit/            # Unit tests for individual functions/classes
├── integration/     # Integration tests for multiple components
├── e2e/            # End-to-end tests
├── fixtures/       # Shared test fixtures and data
└── conftest.py     # Pytest configuration and shared fixtures
```

## Guidelines

- Name test files `test_<module_name>.py`
- Name test functions `test_<function_name>_<scenario>()`
- Use pytest markers for categorisation:
  - `@pytest.mark.unit` for unit tests
  - `@pytest.mark.integration` for integration tests
  - `@pytest.mark.slow` for slow-running tests
- Aim for 80%+ code coverage
- Run tests with: `pytest tests/`
- Run with coverage: `pytest --cov=src --cov-report=term-missing tests/`
