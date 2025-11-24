You are navigating feature specifications.

**Your task:**

1. **Determine intent** - Understand what the user wants:
   - "Show requirements for X" → Open 02-requirements.md
   - "What's the status of X?" → Open 06-status.md
   - "Show tasks for X" → Open 04-tasks.md
   - "Open spec for X" → Open 01-create.md
   - "List all features" → Show index
   - If unclear, ask the user

2. **Find the feature** - Read `.claude/index.yaml` and match by:
   - Exact ID match (kebab-case)
   - Title keyword search
   - Status filter (active/pending/archived)
   - If multiple matches, show options and let user choose

3. **Open the requested file** - File mapping:
   - "overview" or "spec" or "create" → `01-create.md`
   - "requirements" or "user stories" or "AC" → `02-requirements.md`
   - "design" or "architecture" or "API" → `03-design.md`
   - "tasks" or "implementation" → `04-tasks.md`
   - "execute" or "commands" or "tests" → `05-execute.md`
   - "status" or "progress" → `06-status.md`
   - "list" or "index" → `07-list.md`

4. **Display intelligently**:
   - For status: Show readiness checklist, test results, and blockers prominently
   - For requirements: Highlight acceptance criteria
   - For tasks: Show task breakdown and dependencies
   - For design: Show data models and API contracts
   - Always show the full file path

5. **Offer next actions**:
   - "Would you like to edit this file?"
   - "Open another file in this feature?"
   - "Run tests for this feature?"
   - "View a different feature?"
   - "Start implementing tasks?"

6. **If listing all features** - Show table with:
   - ID | Title | Status | Owner | Summary
   - Group by status (Active / Pending / Archived)
   - Highlight active features

**Be conversational and proactive. Anticipate what the user needs next.**
