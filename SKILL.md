---
name: scaffold-skill
description: Use when you need a contract which provides a detailed scaffold for structuring skills. It can be called to create, update, edit, validate and make an existing skill conform to this scaffold.
---

# `skill-scaffold`

## Skill Overview

A comprehensive workflow meta-skill to streamline the creation of skills, ensuring adherence to established project conventions and best practices. 

## Workflow Sequence

The table below provides an overview of workflow. Step-by-step implementation of the same is found in [Core Operation Flow](#core-operation-flow)

| Stage | Description | Workflow | Inputs | Outputs |
| :--- | :--- | :--- | :--- | :--- |
| **1. Structure Mapping** (directory-standard) | Establish the target skill directory hierarchy. | [directory-standard.md](assets/general-guidelines/directory-standard.md) | Skill name and description by user. | Directory plan |
| **2. SKILL.md Validation** (skill-standard) | Define SKILL.md schema and required sections based on selected structure. | `assets/structures/<structure-name>/skill-standard.md` | Skill name and description by user | `SKILL.md` draft |
| **3. `assets/` Template Validation** (assets-standard) | Define required files and formats in `assets/` based on selected structure. | `assets/structures/<structure-name>/assets-standard.md` | Workflow stages mapped in `SKILL.md` draft | assets template files |
| **4. `references/` Template Validation** (references-standard) | Define required files and formats in `references/`. | [references-standard.md](assets/general-guidelines/references-standard.md) | Reference needs as drafted in `SKILL.md` | references template files |
| **5. scripts/ Template Validation** (scripts-standard) | Define required files and formats in `scripts/`. | [scripts-standard.md](assets/general-guidelines/scripts-standard.md) | Script needs | script files in intended skill |
| **6. Validation** | Run schema, frontmatter, assets, naming convention, and checklist validators. | [Scripts](scripts/) | Skill artifacts | Validation results |
| **7. Review & Handover** | Present artifacts for verification and approval. | Inline in this skill | Completed artifacts | User approval |


## Pre-stage Checkpoint

### Workflow Selection
Before starting, identify the appropriate workflow structure from [structure-list.json](assets/structure-list.json). The choice of `<structure-name>` (sequential, conditional, selection, or iterative) determines the specific `skill-standard.md` and `assets-standard.md` to be used.

### HITL / Autopilot 
Determine whether the user is asking for 'Execution on Autopilot' (only when specified) or 'Execution with Human In The Loop (HITL)' (default).

1. **Human in the Loop (HITL) Execution**: After each step, provide a clear handover and wait for user confirmation. However, this section will not be applicable if user specifically asks for execution to be done on '**Autopilot**' (Check `2. Autopilot Execution` below).
    
2. **Autopilot Execution**:
    
    - Autopilot Execution is for autonomous execution of workflow when user has enough confidence in skill execution.

    - When execution on 'Autopilot' is explicitly requested by the user, the agent will automatically proceed to the next step in the workflow after generating current step's output, assuming the user is satisfied with the progress. 

    - Autopilot option can be requested subsequent to commencement during handover, at any stage of the creation, and it shall only apply to subsequent steps.


## Core Operation Flow

### Progress Tracking
Before starting, ensure [checklist.md](references/checklist.md) and style specific checklist in `references/checklist-<skill-dev-style>.md` is initialized and stored in `.agents/skills-diary/<skill-worked-on>/[<instance-name>]/checklist.md` and `.agents/skills-diary/<skill-worked-on>/[<instance-name>]/checklist-<skill-dev-style>.md`. 

After completing each stage below, you MUST update relevant checklist by marking the corresponding checkbox as completed (`[x]`).

### Stages
1. **Structure Mapping**: Refer [directory-standard.md](assets/general-guidelines/directory-standard.md) in the current skill to establish the target hierarchy for the new skill. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

2. **`SKILL.md` Validation**: Select the appropriate structure from [structure-list.json](assets/structure-list.json). Refer to the corresponding `skill-standard.md` (e.g., `assets/structures/conditional/skill-standard.md`) to ensure the `SKILL.md` file adheres to project schemas and generate `SKILL.md` in the root of the project. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

3. **`assets/` Template Validation**: Refer to the structure-specific `assets-standard.md` (e.g., `assets/structures/conditional/assets-standard.md`) to ensure each file generated in `assets/` adheres to project schemas and generate requisite files in the `assets/` directory. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

4. **`references/` Template Validation**: Refer [references-standard.md](assets/general-guidelines/references-standard.md) to ensure each file generated in `references/` adheres to project schemas and generated requisite files in `references/` directory located in project. This includes generating the specific `checklist.md` for the target skill's style. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

5. **`scripts/` Template Validation**: Refer [scripts-standard.md](assets/general-guidelines/scripts-standard.md) to ensure each file generated in `scripts/` adheres to project schemas and generated requisite files in `scripts/` directory located in project. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

6. **Validation**: Run [`validate-frontmatter`](./scripts/validate-frontmatter.ps1), [`validate-schemas`](./scripts/validate-schemas.ps1), [`validate-assets`](./scripts/validate-assets.ps1), [`validate-naming-convention`](./scripts/validate-naming-convention.ps1), and [`validate-checklist`](./scripts/validate-checklist.ps1) to verify strict adherence to structural requirements without dictating content prose. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

7. **Review & Handover**: Present the finalized artifacts for user verification and formal approval. Update checklist mentioned in [progress tracking](#progress-tracking) section, upon completion.

### Requirement Clarification
Interactively prompt the user to provide any missing information or specific skill logic at any stage during which such information is required.


## Handover & Confirmation
- **No Placeholders**: Ensure all necessary files are generated as real and actionable contexts.
- **Handover & Confirmation**: After each step, provide a clear handover and wait for user confirmation (unless Autopilot is enabled).
- **Autopilot Protocol**: When the user explicitly asks for the skill to be built in `Autopilot mode`, the agent will automatically give a best-fit answer to any clarifications required from the user.
- **Directory Verification**: Display the directory tree representation of the created skill to the user for final confirmation, e.g.:
```text
<skill-name>/
    SKILL.md
    assets/
        01-first-stage.md
        ...
    references/
        checklist.md
    scripts/
```


## Additional Instructions

All temporary scripts generated while execution of skills (scripts which will be deleted after execution) will be written in `.agents/skills-diary/temp-scripts/<timestamp>/` as directory

