You are executing tests for a feature implementation.

**Your task:**

1. **Ask which feature to test** - If not specified, show available features from `.claude/index.yaml` and let user choose

2. **Read the feature spec** - Open `.claude/features/{status}/{feature-name}/`:
   - Check `02-requirements.md` for acceptance criteria and required tests
   - Check `05-execute.md` for test commands
   - Check `06-status.md` for current test status

3. **Run unit tests** - Execute:
   ```bash
   pytest tests/unit/ -v
   ```
   Or feature-specific:
   ```bash
   pytest tests/unit/test_{feature_name}.py -v --cov
   ```

4. **Run integration tests** - Execute:
   ```bash
   pytest tests/integration/ -v
   ```

5. **Analyse results** - For each test:
   - Capture pass/fail status
   - Note any error messages
   - Check coverage metrics

6. **Update status file** - Update `.claude/features/{status}/{feature-name}/06-status.md`:
   - Add test results to verification artifacts JSON array
   - Update readiness checklist (tests_passing: true/false)
   - Add any blockers or failures to blockers section
   - Update next steps

7. **Report to user**:
   - Summary of test results (X passed, Y failed)
   - List any failing tests with error details
   - Show updated readiness status
   - Suggest next actions (fix failing tests, review coverage, etc.)

8. **If tests fail** - Offer to:
   - Show the failing test code
   - Analyse the error and suggest fixes
   - Open relevant implementation files

**Be proactive: automatically run tests, analyse results, update status, and provide actionable feedback.**
