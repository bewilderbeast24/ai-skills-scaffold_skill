# `assets/`

This document outlines the standards for creating and maintaining each file within the `assets/` directory to ensure uniformity, predictability, and ease of use.

## Standards

### Naming Pattern
- Use the pattern `NN-verb-noun.md` (e.g., `01-analyze-codebase.md`).
- Ensure the numbering matches the sequence in `SKILL.md`.

### File Componenets

#### 1. Header Hierarchy


- **Title**: MUST be the unique step title.
    - Format: `# Step: <index>-<slug>` (e.g., `# Step: 01-gather-requirements`).

- **Procedures**: REQUIRED (additional maybe added if needed) sections in exact order:
    1. `## Description`
    2. `## Purpose`
    3. `## Pre-stage Checkpoint`
        3.1. `### Version Control`
    4. `## Workflow`
        3.2. `### Process`
        3.3. `### Output Format`
    5. `## Post-stage Checkpoint`
        5.1. `### Progress Tracking`
        5.2. `### Version Control`
        5.3. `### Human in the Loop (HITL)`
        5.4. `### Auto pilot`


#### 2. Section Specifications

- **Description**: Concise summary of stage outcomes.
- **Purpose**: Bulleted list of key objectives.
- **Pre-stage Checkpoint**: Bulleted prerequisites and mandatory `git` commands to be executed before carrying out any changes.
- **Workflow**:
    - **Process**: Sequential bulleted actions explaining process.
    - **Output Format**: Explicit file paths, data schemas, Default Root Directory, and Sub-directory placement.
- **Post-stage Checkpoint**:
    - **Progress Tracking**: Instructions to update `.agents/skills-diary/<skill-name>/[<instance-name>]/checklist.md` by marking the current phase as completed.
    - **Version Control**: Standardized `git` command templates.
    - **Human in the loop (HITL)**: State transition logic based on user input.
    - **Auto pilot**: Deterministic logic for non-interactive execution.


#### 3. Formatting & Syntax

- **Bold**: Use `**text**` for keywords, file paths, and mandatory terms.
- **Italics**: Use `*text*` for operational modes or secondary emphasis.
- **Inline Code**: Use `` `code` `` for commands, variables, and filenames.
- **Code Blocks**: Use triple backticks with language identifiers (e.g., `bash`).
- **Lists**: Use hyphens (`-`) exclusively for unordered lists.
- **Hyperlinks**: ALL references to `assets/` or `references/` MUST be hyperlinked: `[filename](path/to/filename)`.


#### 4. Operational Constraints

- **Imperative Language**: Use direct commands (e.g., "Execute", "Verify", "Commit").
- **Zero Redundancy**: Do not repeat information across sections.
- **Strict Schema**: Any deviation from this structure is a validation failure.
