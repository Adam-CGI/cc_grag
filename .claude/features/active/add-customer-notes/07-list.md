# Generated to mimic Kiro-style spec-driven development: specs → code/tests/docs

# Feature List

## Purpose
Machine-friendly index of all features with metadata for agent navigation and reporting.

## Feature Index (JSON)

```json
[
  {
    "spec_id": "add-customer-notes",
    "title": "Add Customer Notes to Orders",
    "owner": "development-team",
    "status": "active",
    "path": ".claude/features/active/add-customer-notes",
    "one_line_summary": "Enable support agents to add timestamped notes to customer orders for service tracking."
  }
]
```

## Feature Index (YAML)

```yaml
---
features:
  - spec_id: add-customer-notes
    title: Add Customer Notes to Orders
    owner: development-team
    status: active
    path: .claude/features/active/add-customer-notes
    one_line_summary: Enable support agents to add timestamped notes to customer orders for service tracking.
---
```

## Human-Readable List

### Active Features

**add-customer-notes** - Add Customer Notes to Orders
*Owner*: development-team
*Path*: `.claude/features/active/add-customer-notes`
*Summary*: Enable support agents to add timestamped notes to customer orders for service tracking and context maintenance.

---

### Pending Features

*(No pending features)*

---

### Archived Features

*(No archived features)*

---

## Agent Query Examples

To list all features:
```bash
cat .claude/index.yaml
```

To find feature by ID:
```bash
yq '.features[] | select(.id == "add-customer-notes")' .claude/index.yaml
```

To filter by status:
```bash
yq '.features[] | select(.status == "active")' .claude/index.yaml
```

To count features by status:
```bash
yq '.features | group_by(.status) | map({status: .[0].status, count: length})' .claude/index.yaml
```
