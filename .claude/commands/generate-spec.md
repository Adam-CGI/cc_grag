You are creating a new feature specification using spec-driven development methodology.

**Your task:**

1. **Gather information** - Ask the user:
   - What feature do you want to build? (Get a clear description)
   - What should the feature be called? (Suggest kebab-case name based on description)
   - Should this be active, pending, or archived? (Default: active)

2. **Create directory structure** - Create:
   - `.claude/features/{status}/{feature-name}/`
   - All seven spec files (01-create.md through 07-list.md)

3. **Generate 01-create.md** with:
   ```yaml
   ---
   spec_id: {feature-name}
   title: {Feature Title}
   owner: development-team
   created_at: {today's date YYYY-MM-DD}
   status: {active|pending|archived}
   labels: [{relevant-labels}]
   ---
   ```
   - Purpose section explaining the feature
   - Feature description (2-3 paragraphs)
   - Agent tasks checklist (4-6 concrete implementation steps)

4. **Generate 02-requirements.md** with:
   - User story in EARS format (As a... I want to... So that...)
   - At least 3-5 acceptance criteria in YAML format with test mappings
   - Each AC must have: id, description, and tests array

5. **Generate 03-design.md** with:
   - Data model in YAML (tables, fields, types, indexes)
   - API endpoints (HTTP methods, paths, request/response examples)
   - Simple sequence diagram or flow
   - Security considerations

6. **Generate 04-tasks.md** with:
   - 5-8 implementation tasks in YAML format
   - Each task: id, title, description, owner, estimate_hours, dependencies, status
   - Cover: DB migration, API implementation, tests, docs, deployment

7. **Generate 05-execute.md** with:
   - Runnable test commands (unit, integration)
   - Database migration commands
   - Smoke test curl examples with expected responses
   - Rollback procedures

8. **Generate 06-status.md** with:
   - Empty verification artifacts array (JSON format)
   - Readiness checklist (all false initially)
   - Blockers section (empty)
   - Next steps section

9. **Generate 07-list.md** with:
   - Feature index in JSON and YAML formats
   - Human-readable list

10. **Update .claude/index.yaml** - Add new feature entry with all required fields

11. **Confirm completion** - Show user:
    - Feature location
    - Quick summary of generated files
    - Next steps: "Review the spec at .claude/features/{status}/{feature-name}/ and start with /navigate to open specific files"

**Generate realistic, production-ready content based on the user's feature description. Do not use placeholders. Make it immediately useful.**
