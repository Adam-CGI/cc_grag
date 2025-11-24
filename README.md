# Python Project Template

AI-driven development quickstart template using Claude Code with emphasis on clean architecture, functional programming principles, and production-ready code.

## Quick Start

### Automated Setup

Run the setup script to automatically configure your development environment:

```bash
./setup.sh
```

This will:
- Check for required tools (Python 3.11+, uv, git, npx)
- Create virtual environment
- Install all dependencies
- Set up pre-commit hooks
- Create directory structure
- Configure environment variables
- Run initial code quality checks

### Manual Setup

If you prefer manual setup or need to troubleshoot:

1. **Create virtual environment**
   ```bash
   uv venv
   ```

2. **Activate virtual environment**
   ```bash
   source .venv/bin/activate  # Unix/macOS
   .venv\Scripts\activate     # Windows
   ```

3. **Install dependencies**
   ```bash
   uv sync
   ```

4. **Configure environment variables**
   ```bash
   cp .env.example .env
   # Edit .env and add your credentials
   ```

5. **Set up pre-commit hooks**
   ```bash
   pre-commit install
   pre-commit run --all-files
   ```

## Project Structure

```
.
├── src/                 # Main application source code
│   ├── domain/          # Core business logic (pure functions, domain models)
│   ├── application/     # Use cases, orchestration
│   ├── infrastructure/  # Database, external services, file I/O
│   ├── api/            # REST API endpoints, request/response models
│   └── cli/            # Command-line interface
├── tests/              # All test files (mirrors src/ structure)
│   ├── unit/           # Unit tests
│   ├── integration/    # Integration tests
│   └── fixtures/       # Test fixtures and data
├── data/               # Project data files (ignored by git)
├── notebooks/          # Jupyter notebooks for exploration
├── scripts/            # Utility scripts
└── docs/               # Project documentation
```

## Development

### Common Commands

```bash
# Add dependencies
uv add <package>              # Production dependency
uv add --dev <package>        # Development dependency

# Code quality
ruff check src/               # Run linter
ruff format src/              # Format code
mypy src/                     # Type checking

# Testing
pytest tests/                 # Run tests
pytest --cov=src tests/       # Run tests with coverage

# Pre-commit
pre-commit run --all-files    # Run all hooks
```

### MCP Servers

This project uses Model Context Protocol (MCP) servers for enhanced development:

- **Context7** (`@upstash/context7-mcp`): Library documentation and code generation
- **GitHub** (`@modelcontextprotocol/server-github`): GitHub integration

Configure these in your global Claude Code MCP settings.

## Spec-Driven Development

This project uses an **automated, AI-driven spec-driven development workflow**. Claude Code handles the entire lifecycle from specification to implementation - you just describe what you want to build.

### How It Works

```
You describe → Claude generates spec → Claude implements → Claude tests → Done
```

### Commands

Three simple slash commands drive the entire workflow:

#### `/generate-spec` - Create New Feature
Tell Claude what feature you want to build, and it will:
- Generate complete specification across 7 phases
- Create user stories with acceptance criteria (EARS methodology)
- Design data models and API contracts
- Break down implementation tasks with estimates
- Set up test frameworks and commands
- Create status tracking and verification checklists

**Example:**
```
User: /generate-spec
Claude: What feature would you like to build?
User: I want to add a wishlist feature where users can save products
Claude: [Generates complete spec with requirements, design, tasks, etc.]
```

#### `/navigate` - Browse and Edit Specs
Conversationally explore and modify feature specifications:
- "Show me the requirements for wishlist"
- "What's the status of the order notes feature?"
- "List all active features"
- "Open the tasks for wishlist"

Claude understands natural language and opens the right files automatically.

#### `/run-tests` - Execute and Verify
Run tests and automatically update feature status:
- Executes unit and integration tests
- Analyses results and coverage
- Updates verification status in spec
- Identifies blockers and suggests fixes

Claude handles everything - running tests, analysing results, updating documentation.

### Seven-Phase Specification

Each feature automatically gets seven comprehensive files:

1. **01-create.md** - Overview, purpose, and initial spec
2. **02-requirements.md** - User stories and acceptance criteria
3. **03-design.md** - Architecture, data models, API contracts
4. **04-tasks.md** - Implementation tasks with dependencies
5. **05-execute.md** - Test and deployment commands
6. **06-status.md** - Progress tracking and verification
7. **07-list.md** - Feature index and metadata

All files are:
- **Machine-parseable** (YAML/JSON) for automation
- **Production-ready** (no placeholders or TODOs)
- **Test-mapped** (acceptance criteria → test cases)
- **Fully detailed** (immediately actionable)

### Directory Structure

```
.claude/
├── index.yaml                    # Automatic feature registry
├── commands/                     # Slash command definitions
│   ├── generate-spec.md         # /generate-spec
│   ├── run-tests.md             # /run-tests
│   └── navigate.md              # /navigate
└── features/
    ├── active/                  # In-progress features
    ├── pending/                 # Planned features
    └── archived/                # Completed features
```

### Example Workflow

```
1. You: "I need a feature to let users rate products"

2. Claude: [Runs /generate-spec internally]
   - Creates .claude/features/active/product-ratings/
   - Generates all 7 spec files with complete details
   - Updates index.yaml

3. Claude: "I've created the spec. Ready to implement?"

4. You: "Yes, start with the database"

5. Claude: [Reads 04-tasks.md, implements TASK-001]
   - Creates migration file
   - Writes implementation
   - Generates tests

6. Claude: [Runs /run-tests internally]
   - Executes tests
   - Updates 06-status.md with results
   - Reports: "All tests passing. Ready for next task?"
```

### Key Features

**Fully Automated** - Claude handles file creation, content generation, test execution, and status tracking

**Natural Language** - Describe features conversationally, no need to learn templates

**Production-Ready** - Generated specs and code are complete and immediately usable

**Test-Driven** - Acceptance criteria automatically map to test cases

**Intelligent** - Claude anticipates next steps and offers contextual actions

### Best Practices

1. **Start conversations with feature descriptions** - "I want to add X feature"
2. **Let Claude guide you** - It knows the workflow and will ask the right questions
3. **Review generated specs** - Use `/navigate` to explore what was created
4. **Iterative refinement** - Ask Claude to update requirements or design as needed
5. **Stay in conversation** - Claude maintains context across the entire feature lifecycle

## Code Style

- British English for all documentation and code
- Python 3.11+ with modern type hints
- NumPy-style docstrings
- Maximum line length: 100 characters
- Functional programming principles preferred
- No emojis in code or documentation

See `.claude/CLAUDE.md` for complete coding standards and architecture guidelines.

## Contributing

1. Create feature branch: `feature/<description>`
2. Make changes following project standards
3. Ensure all tests pass and pre-commit hooks succeed
4. Submit pull request with clear description

## Licence

[Add your licence here]
