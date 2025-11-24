#!/usr/bin/env bash

set -e

# Colours for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Colour

# Helper functions
print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

check_command() {
    if command -v "$1" &> /dev/null; then
        return 0
    else
        return 1
    fi
}

# Script header
echo ""
echo "╔════════════════════════════════════════════════════════╗"
echo "║  Python Project Template Setup                         ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Check prerequisites
print_step "Checking prerequisites..."

# Check Python version
if check_command python3; then
    PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
    PYTHON_MAJOR=$(echo "$PYTHON_VERSION" | cut -d. -f1)
    PYTHON_MINOR=$(echo "$PYTHON_VERSION" | cut -d. -f2)

    if [ "$PYTHON_MAJOR" -eq 3 ] && [ "$PYTHON_MINOR" -ge 11 ]; then
        print_success "Python $PYTHON_VERSION found"
    else
        print_error "Python 3.11+ required, found $PYTHON_VERSION"
        exit 1
    fi
else
    print_error "Python 3 not found. Please install Python 3.11 or later."
    exit 1
fi

# Check uv
if check_command uv; then
    UV_VERSION=$(uv --version 2>&1 | awk '{print $2}')
    print_success "uv $UV_VERSION found"
else
    print_error "uv not found. Install it with: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

# Check git
if check_command git; then
    print_success "git found"
else
    print_error "git not found. Please install git."
    exit 1
fi

# Check npx (for MCP servers)
if check_command npx; then
    print_success "npx found (required for MCP servers)"
else
    print_warning "npx not found. MCP servers will not be set up automatically."
    print_warning "Install Node.js and npm to enable MCP functionality."
    HAS_NPX=false
fi

echo ""

# Setup environment file
print_step "Setting up environment configuration..."

if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
        print_success "Created .env from .env.example"
        print_warning "Please edit .env and add your credentials"
    else
        print_warning ".env.example not found, creating minimal .env"
        cat > .env << EOF
# GitHub Personal Access Token for MCP integration
GITHUB_PAT=your_github_pat_here
EOF
        print_warning "Please edit .env and add your GitHub PAT"
    fi
else
    print_success ".env already exists"
fi

echo ""

# Create virtual environment
print_step "Creating virtual environment..."

if [ -d .venv ]; then
    print_warning "Virtual environment already exists, skipping creation"
else
    uv venv
    print_success "Virtual environment created"
fi

echo ""

# Install dependencies
print_step "Installing dependencies..."

uv sync
print_success "Dependencies installed"

echo ""

# Setup pre-commit hooks
print_step "Setting up pre-commit hooks..."

if [ -f .pre-commit-config.yaml ]; then
    # Activate virtual environment for pre-commit installation
    source .venv/bin/activate 2>/dev/null || . .venv/bin/activate

    pre-commit install
    print_success "Pre-commit hooks installed"

    # Run pre-commit on all files
    print_step "Running pre-commit hooks on all files..."
    if pre-commit run --all-files; then
        print_success "All pre-commit checks passed"
    else
        print_warning "Some pre-commit checks failed - files have been auto-fixed where possible"
        print_warning "Review the changes and commit them"
    fi
else
    print_warning ".pre-commit-config.yaml not found, skipping pre-commit setup"
fi

echo ""

# Setup MCP servers (if npx is available)
if [ "${HAS_NPX}" != "false" ]; then
    print_step "Setting up MCP servers..."

    # Check if Claude Code config exists
    if [ -f .claude/settings.local.json ]; then
        print_success "Claude Code configuration found"

        # Check for MCP server configuration
        print_warning "MCP servers need to be configured in your global Claude Code settings"
        echo ""
        echo "Add the following to your global Claude Code MCP configuration:"
        echo ""
        echo "Context7 MCP Server:"
        echo "  npx -y @upstash/context7-mcp@latest"
        echo ""
        echo "GitHub MCP Server:"
        echo "  npx -y @modelcontextprotocol/server-github"
        echo "  Environment: GITHUB_PAT=\${GITHUB_PAT}"
        echo ""
    else
        print_warning "Claude Code configuration not found at .claude/settings.local.json"
    fi
fi

echo ""

# Create directory structure if it doesn't exist
print_step "Setting up project directory structure..."

DIRS=(
    "src/domain"
    "src/application"
    "src/infrastructure"
    "src/api"
    "src/cli"
    "tests/unit"
    "tests/integration"
    "tests/fixtures"
    "data/raw"
    "data/processed"
    "data/external"
    "notebooks"
    "scripts"
    "docs/adr"
    "docs/guides"
)

for dir in "${DIRS[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"

        # Create __init__.py for Python packages
        if [[ "$dir" == src/* ]]; then
            touch "$dir/__init__.py"
        fi

        # Create README.md for documentation directories
        if [[ "$dir" == docs/* ]]; then
            echo "# $(basename "$dir")" > "$dir/README.md"
        fi
    fi
done

print_success "Directory structure verified"

echo ""

# Setup git ignore for data directory
print_step "Configuring git ignore for data directory..."

if ! grep -q "^data/" .gitignore 2>/dev/null; then
    echo "" >> .gitignore
    echo "# Data directory (ignored by default)" >> .gitignore
    echo "data/" >> .gitignore
    print_success "Added data/ to .gitignore"
else
    print_success "data/ already in .gitignore"
fi

echo ""

# Final summary
echo "╔════════════════════════════════════════════════════════╗"
echo "║  Setup Complete!                                       ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
echo "Next steps:"
echo ""
echo "1. Activate the virtual environment:"
echo "   source .venv/bin/activate"
echo ""
echo "2. Edit .env and add your credentials:"
echo "   - GITHUB_PAT for GitHub MCP integration"
echo ""
echo "3. Configure MCP servers in your global Claude Code settings"
echo ""
echo "4. Start coding!"
echo ""
echo "Useful commands:"
echo "  uv add <package>           Add a new dependency"
echo "  uv add --dev <package>     Add a development dependency"
echo "  uv sync                    Sync dependencies"
echo "  ruff check src/            Run linter"
echo "  ruff format src/           Format code"
echo "  mypy src/                  Run type checker"
echo "  pytest tests/              Run tests"
echo "  pre-commit run --all-files Run all pre-commit hooks"
echo ""
