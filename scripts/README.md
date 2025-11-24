# Scripts

This directory contains utility scripts for automation, deployment, and maintenance.

## Purpose

- Data processing pipelines
- Database migrations
- Deployment automation
- Development utilities
- CI/CD helper scripts

## Guidelines

- Make scripts executable: `chmod +x script_name.sh`
- Use proper shebangs: `#!/usr/bin/env python3` or `#!/usr/bin/env bash`
- Add clear docstrings/comments explaining purpose and usage
- Consider using `click` or `typer` for complex CLI scripts
- Document script dependencies and requirements

## Examples

```
scripts/
├── setup_dev_env.sh       # Set up development environment
├── run_data_pipeline.py   # Execute data processing pipeline
├── deploy.sh              # Deployment automation
└── backup_database.py     # Database backup utility
```
