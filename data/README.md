# Data

This directory contains project data files.

## Structure

```
data/
├── raw/         # Original, immutable data files
├── processed/   # Cleaned and transformed data
└── external/    # Data from external sources (third-party APIs, downloads)
```

## Guidelines

- **Never commit large datasets to git** (use `.gitignore`)
- Keep raw data immutable - never modify original files
- Document data sources and update dates
- Use appropriate formats:
  - CSV for small tabular data
  - Parquet for large datasets
  - JSON for structured/nested data
- Consider using data versioning tools (DVC) for large datasets
- Add a `data_sources.md` file to document where data comes from

## .gitignore

Large data files are automatically ignored. Use `.gitkeep` files or README files to track empty directories.
