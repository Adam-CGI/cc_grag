# Claude Code Project Instructions

This file provides guidance to Claude Code when working with code in this repository.

## Project Overview

This is a Python project with emphasis on clean architecture, functional programming principles, and production-ready code. The project may involve data science, AI development, cloud services, APIs, and general software development.

## Development Environment

### MCP Servers

This project is configured with Model Context Protocol (MCP) servers to enhance development capabilities:

#### Context7 (@upstash/context7-mcp)

Always use context7 when you need:
- Code generation assistance
- Setup or configuration steps
- Library/API documentation
- Framework-specific guidance

This means you should automatically use the Context7 MCP tools to resolve library IDs and retrieve library documentation without being explicitly asked. When encountering unfamiliar libraries, APIs, or frameworks, proactively use context7 to access up-to-date documentation and best practices.

#### GitHub (@modelcontextprotocol/server-github)

Always use the GitHub MCP server when you need to:
- Create, update, or manage GitHub issues and pull requests
- Search repositories and code across GitHub
- Manage branches and repository settings
- Read or update files in GitHub repositories
- Access repository metadata and statistics

The GitHub server is authenticated using the `GITHUB_PAT` environment variable, which is loaded from the project's `.env` file.

### Package Management

- Use `uv` for all package management and virtual environment operations
- Always commit `uv.lock` files to version control
- Structure dependencies in `pyproject.toml` with clear groups:
  - Main dependencies for production code
  - `dev` group for development tools (ruff, mypy, pytest, pre-commit)
  - `test` group for testing dependencies
  - `docs` group for documentation tools if applicable
- Pin Python version explicitly in `pyproject.toml` (Python 3.11+)

### Virtual Environment

```bash
# Create environment
uv venv

# Activate environment
source .venv/bin/activate  # Unix/macOS
.venv\Scripts\activate     # Windows

# Install dependencies
uv sync

# Add new packages
uv add <package>

# Add dev dependencies
uv add --dev <package>
```

### Pre-commit Hooks

- Use pre-commit hooks to enforce code quality standards automatically
- Configure in `.pre-commit-config.yaml`
- Run hooks on all files: `pre-commit run --all-files`
- Hooks should include at minimum:
  - `ruff` for linting and formatting
  - `mypy` for type checking
  - Trailing whitespace removal
  - End-of-file fixer
  - YAML/JSON validation

## Code Style and Standards

### General Principles

- Prefer functional programming patterns where appropriate
- Maintain clear separation of concerns
- No placeholder code, hardcoded fallbacks, or test scripts
- All code must be production-ready and deployment-focused
- Write for maintainability and clarity over cleverness
- Follow the principle of least surprise

### Language

- Use British English for all documentation, comments, docstrings, and variable names
- Examples: `colour`, `analyse`, `initialise`, `serialise`, `optimise`

### Formatting

- No emojis in code, comments, or documentation
- Use `ruff` for code formatting and linting
- Maximum line length: 100 characters
- Use double quotes for strings
- Use trailing commas in multi-line collections

### Type Hints

- Require type annotations for all function signatures and class attributes
- Use Python 3.11+ type hint syntax (use `|` for unions, not `Union`)
- For complex types, import from `collections.abc` and `typing` as needed
- Use `typing.Self` for methods returning instances of their own class

```python
def process_data(items: list[dict[str, int]], threshold: float = 0.5) -> list[str]:
    """Process data and return filtered results."""
    ...
```

### Documentation

- Use NumPy-style docstrings for all public functions and classes
- Private functions may omit docstrings if the implementation is self-explanatory
- Include type information in docstrings even when type hints are present

```python
def function_name(param1: int, param2: str) -> bool:
    """
    Brief description of function.

    Extended description if needed, explaining the purpose,
    behaviour, and any important details.

    Parameters
    ----------
    param1 : int
        Description of param1.
    param2 : str
        Description of param2.

    Returns
    -------
    bool
        Description of return value.

    Raises
    ------
    ValueError
        When param1 is negative.

    Examples
    --------
    >>> function_name(5, "test")
    True
    """
    ...
```

## Architecture and Design

### Functional Programming

- Prefer pure functions where possible
- Avoid side effects in core business logic
- Use immutable data structures (`tuple`, `frozenset`, `dataclasses` with `frozen=True`)
- Push impure operations (I/O, database calls, API requests, cloud service calls) to the edges
- Use higher-order functions and function composition

```python
# Pure core logic
def calculate_score(data: dict[str, float]) -> float:
    """Calculate average score from data."""
    return sum(data.values()) / len(data)

# Impure wrapper for I/O
def load_and_calculate() -> float:
    """Load data and calculate score."""
    data = load_data_from_db()  # Side effect
    return calculate_score(data)  # Pure function
```

### Separation of Concerns

- Separate business logic from infrastructure concerns
- Layer structure (from inside out):
  - **Domain/Core**: Pure business logic, no external dependencies
  - **Application**: Use cases and orchestration
  - **Infrastructure**: Database, API clients, cloud services, file I/O
  - **Presentation**: CLI, API endpoints, serialisation

- Each layer should only depend on inner layers, never outer ones
- Use dependency injection for testability (pass dependencies as parameters)

### Module Organisation

- Use packages for related functionality
- Keep modules focused on a single responsibility
- This repository follows a standard Python project structure:

```
.
├── src/                 # Main application source code
│   ├── domain/          # Core business logic (pure functions, domain models)
│   ├── application/     # Use cases, orchestration
│   ├── infrastructure/  # Database, external services, file I/O, cloud clients
│   ├── api/            # REST API endpoints, request/response models
│   └── cli/            # Command-line interface
├── tests/              # All test files (mirrors src/ structure)
│   ├── unit/           # Unit tests
│   ├── integration/    # Integration tests
│   └── fixtures/       # Test fixtures and data
├── data/               # Project data files (ignored by git)
│   ├── raw/            # Original, immutable data
│   ├── processed/      # Cleaned and transformed data
│   └── external/       # External data sources
├── notebooks/          # Jupyter notebooks for exploration
├── scripts/            # Utility scripts (data pipelines, deployment, etc.)
├── docs/               # Project documentation
│   ├── adr/            # Architecture Decision Records
│   └── guides/         # User and developer guides
└── .claude/            # Claude Code configuration
```

**Important**: Each directory contains a `README.md` file with specific guidelines. Refer to these when working in that area of the codebase.

### Error Handling

- Define custom exception hierarchy in `domain/exceptions.py`
- Raise specific exceptions, never use bare `except:`
- Let exceptions propagate unless you can handle them meaningfully
- Use `ValueError` for invalid arguments
- Use `TypeError` for wrong types (though type hints should prevent this)
- Document raised exceptions in docstrings

```python
class DomainException(Exception):
    """Base exception for domain errors."""
    pass

class InvalidDataError(DomainException):
    """Raised when data fails validation."""
    pass

class ResourceNotFoundError(DomainException):
    """Raised when a required resource is not found."""
    pass
```

## Testing

### Framework and Tools

- Use `pytest` for all tests
- Use `pytest-cov` for coverage reporting
- Minimum coverage threshold: 80%
- Run tests with: `pytest tests/`
- Run with coverage: `pytest --cov=src --cov-report=term-missing tests/`

### Test Structure

- Mirror source structure in `tests/` directory
- Name test files `test_<module_name>.py`
- Name test functions `test_<function_name>_<scenario>()`
- Use pytest fixtures for reusable test setup
- Use parametrisation for testing multiple cases

```python
import pytest

@pytest.mark.parametrize("input_val,expected", [
    (0, 0),
    (1, 1),
    (5, 120),
])
def test_factorial_various_inputs(input_val: int, expected: int) -> None:
    """Test factorial function with various inputs."""
    assert factorial(input_val) == expected
```

### Testing Philosophy

- Test behaviour, not implementation
- Focus on pure functions (easy to test)
- Use dependency injection rather than excessive mocking
- Prefer real objects over mocks when practical
- Mock only external services (databases, APIs, cloud services, file system)
- No test scripts or hardcoded test data in production code
- Test edge cases and error conditions
- For data pipelines, test with realistic sample data

### Integration and End-to-End Tests

- Mark integration tests with `@pytest.mark.integration`
- Mark slow tests with `@pytest.mark.slow`
- Use appropriate fixtures for database setup/teardown
- Consider contract testing for external API dependencies

## Code Quality

### Static Analysis

- Run `mypy` for type checking: `mypy src/`
- Run `ruff` for linting and formatting: `ruff check src/` and `ruff format src/`
- Configure in `pyproject.toml`:

```toml
[tool.ruff]
line-length = 100
target-version = "py311"

[tool.ruff.lint]
select = ["E", "F", "I", "N", "UP", "B", "C4", "SIM", "TCH"]
ignore = []

[tool.mypy]
strict = true
python_version = "3.11"
warn_return_any = true
warn_unused_configs = true
disallow_untyped_defs = true
```

### Complexity Limits

- Maximum function length: 50 lines
- Maximum cyclomatic complexity: 10
- If a function exceeds these limits, refactor into smaller functions

### Import Standards

- Order imports in three sections, separated by blank lines:
  1. Standard library imports
  2. Third-party imports
  3. First-party imports
- Use absolute imports for clarity
- No star imports (`from x import *`)

```python
import os
from pathlib import Path

import numpy as np
import pandas as pd

from src.domain.models import DataPoint
from src.infrastructure.database import get_connection
```

### Naming Conventions

- Use `snake_case` for functions, variables, and module names
- Use `PascalCase` for class names
- Use `UPPER_SNAKE_CASE` for constants
- Use leading underscore for private/internal items: `_private_function()`
- Avoid single-letter variable names except for:
  - Loop indices: `i`, `j`, `k`
  - Coordinates: `x`, `y`, `z`
  - Temporary variables in comprehensions: `[x for x in items]`

## Security

### General Security Practices

- Never hardcode credentials, API keys, or secrets in code
- Use environment variables or secure secret management (AWS Secrets Manager, Azure Key Vault, etc.)
- Validate all external input at system boundaries
- Sanitise user input to prevent injection attacks (SQL, command, XSS)
- Use parameterised queries for database operations
- Follow principle of least privilege for service accounts and IAM roles

### Sensitive Data

- Never log sensitive data (passwords, tokens, PII)
- Use secure random number generation for cryptographic purposes (`secrets` module)
- Hash passwords with appropriate algorithms (bcrypt, argon2)
- Be mindful of PII and data protection regulations (GDPR, CCPA)

### Dependency Security

- Regularly audit dependencies for vulnerabilities: `uv pip list --outdated`
- Keep dependencies up to date with security patches
- Review dependency licences for compliance

## Forbidden Patterns

### Never Use

- No global mutable state
- No star imports: `from module import *`
- No bare `except:` clauses (always specify exception types)
- No mutable default arguments:

```python
# Bad
def append_to(element: int, target: list[int] = []) -> list[int]:
    target.append(element)
    return target

# Good
def append_to(element: int, target: list[int] | None = None) -> list[int]:
    if target is None:
        target = []
    target.append(element)
    return target
```

- No placeholder implementations (`pass`, `TODO`, `NotImplementedError` in main branch)
- No hardcoded credentials or secrets (use environment variables)
- No test scripts in production code
- No commented-out code blocks (use version control)
- No `print()` statements in production code (use proper logging)

## Version Control and Git

### Branching Strategy

- No code is pushed directly to `main` or `master`
- Create feature branches from main: `feature/<description>`
- Create bugfix branches: `bugfix/<description>`
- Use descriptive branch names with hyphens: `feature/add-user-authentication`

### Commit Messages

Use conventional commit format:

- `feat:` for new features
- `fix:` for bug fixes
- `docs:` for documentation changes
- `refactor:` for code refactoring
- `test:` for adding tests
- `chore:` for maintenance tasks
- `perf:` for performance improvements
- `ci:` for CI/CD changes

Write in imperative mood: "Add feature" not "Added feature"
Keep first line under 72 characters
Add detailed description in commit body if needed

### Pull Requests

- All changes must go through pull requests
- Include description of changes and rationale
- Ensure all tests pass before requesting review
- Ensure type checking passes (`mypy`)
- Ensure linting passes (`ruff check`)
- Ensure pre-commit hooks pass

## Deployment Considerations

### Configuration Management

- Use environment variables for all configuration
- Validate required environment variables at startup
- Fail fast with clear error messages if config is missing
- Use `pydantic-settings` or similar for typed configuration:

```python
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    """Application settings."""
    database_url: str
    api_key: str
    log_level: str = "INFO"

    class Config:
        env_file = ".env"
```

### Logging

- Use structured logging (JSON format for production)
- Use Python's `logging` module
- Log levels:
  - `DEBUG`: Detailed debugging information
  - `INFO`: General informational messages
  - `WARNING`: Warning messages for potentially problematic situations
  - `ERROR`: Error messages for serious problems
  - `CRITICAL`: Critical errors causing application failure

- Never use `print()` statements in production code

```python
import logging

logger = logging.getLogger(__name__)

def process_item(item_id: str) -> None:
    """Process a single item."""
    logger.info("Processing item", extra={"item_id": item_id})
    try:
        # Process item
        logger.debug("Item processed successfully", extra={"item_id": item_id})
    except Exception as e:
        logger.error("Failed to process item", extra={"item_id": item_id, "error": str(e)})
        raise
```

### Health Checks and Monitoring

- Implement health check endpoints for services
- Return structured health status (database connection, external service availability)
- Implement graceful shutdown handlers
- Handle `SIGTERM` and `SIGINT` signals properly
- Use appropriate monitoring and alerting (CloudWatch, Datadog, Prometheus, etc.)

### Dependency Management

- Pin direct dependencies with version ranges in `pyproject.toml`
- Use `uv.lock` for reproducible builds
- Regularly update dependencies for security patches
- Document known compatibility issues

### Cloud and Infrastructure

- Use Infrastructure as Code (Terraform, CloudFormation, Pulumi)
- Follow cloud provider best practices (AWS Well-Architected, Azure Best Practices)
- Implement proper error handling and retry logic for cloud service calls
- Use appropriate timeout values for external API calls
- Consider rate limiting and throttling for public APIs

## Domain-Specific Guidelines

### Data Science and ML (when applicable)

- Use appropriate data validation libraries (Pydantic, Pandera) for input data
- Document data schemas and transformations clearly
- Use versioning for datasets and models when appropriate
- Ensure reproducibility with fixed random seeds where needed
- Test data pipelines with realistic sample data
- Consider data drift and model monitoring in production

### API Development (when applicable)

- Use FastAPI or similar framework with automatic OpenAPI documentation
- Implement proper request validation and error responses
- Use appropriate HTTP status codes
- Implement rate limiting and authentication/authorisation
- Version APIs appropriately (`/api/v1/`)

### CLI Development (when applicable)

- Use `click` or `typer` for CLI applications
- Provide helpful error messages and usage information
- Support standard input/output streams for pipeline composition
- Follow UNIX philosophy where appropriate
