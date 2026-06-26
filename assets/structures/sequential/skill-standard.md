# SKILL.md Standard - Sequential

## Overview
A sequential skill follows a linear, step-by-step pipeline. Each stage must be completed before the next one begins. This is ideal for predictable, repeatable processes.

## Frontmatter
Every skill must start with a YAML frontmatter:
```yaml
---
name: <skill-name>
description: <concise-description>
---
```

## Required Sections
*Note: Each required section listed below MUST start with an H2 (`##`) header and proceed downwards using lower-level headers (H3, H4, etc.) for internal organization to ensure structural uniformity across all generated skills.*

1. **Skill Overview**: High-level purpose.
2. **Workflow Sequence**: A table mapping stages to assets/outputs.
3. **Pre-stage Checkpoint**: Specific instructions clarifying what actions require Human In The Loop (HITL) approval versus what the agent can do on Autopilot for this specific skill.
4. **Core Operation Flow**: Step-by-step logic for the agent.
5. **Handover & Confirmation**: Completion criteria and a directory tree visualization of the generated output.

## Workflow Pattern
| Stage | Description | Workflow Asset | Input | Output |
| :--- | :--- | :--- | :--- | :--- |
| **1. Structure Mapping** | Establish target directory hierarchy. | [directory-standard.md](../../general-guidelines/directory-standard.md) | Target name | Directory plan |
| **2. Metadata Validation** | Define skill name, description, and frontmatter. | [skill-standard.md](skill-standard.md) | Details | `SKILL.md` draft |
| **3. Asset Generation** | Create required files in `assets/`. | [assets-standard.md](assets-standard.md) | Requirements | Assets |
| **4. Reference Generation** | Create required files in `references/`. | [references-standard.md](../../general-guidelines/references-standard.md) | References | Templates |
| **5. Script Generation** | Create required files in `scripts/`. | [scripts-standard.md](../../general-guidelines/scripts-standard.md) | Scripts | Scripts |
| **6. Validation** | Run consistency checks. | Inline Scripts | Artifacts | Results |

## Implementation Guidelines
1. **Strict Linear Chaining**: Every stage must produce a concrete output (file, variable, or state) that is explicitly consumed by the subsequent stage. Do not allow "floating" stages that don't contribute to the final goal.
2. **Atomic Stages**: Break down complex tasks into atomic operations. Each stage in the `Workflow Sequence` should correspond to a single, verifiable outcome.
3. **Checklist Integration**: Mandatory progress tracking via `.agents/skills-diary/<skill-name>/[<instance-name>]/checklist.md`. The agent MUST initialize the checklist before starting and "tick off" completed items after each stage.
4. **Implicit Dependency Documentation**: In the `Core Operation Flow`, start each stage description by identifying which artifact from the previous stage is being utilized (e.g., "Using the directory plan from Stage 1, proceed to...").
5. **Fail-Fast Logic**: If a stage fails to produce its required artifact, the skill must include instructions to stop and report the specific missing dependency rather than attempting to proceed.
6. **Artifact Versioning**: If a file is modified across multiple sequential stages, ensure the instructions specify whether to overwrite or create versioned iterations.
