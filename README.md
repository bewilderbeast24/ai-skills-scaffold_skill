# AI Agent Skill Scaffold

The AI Agent Skill Scaffold is a comprehensive development framework and meta-skill designed to standardize the creation, maintenance, and validation of AI Agent skills. It operates as a foundational contract, ensuring that all developed skills adhere to a rigorous architectural blueprint and consistent documentation standards. By providing a structured environment for skill engineering, this repository enables developers to build high-quality, professional-grade agentic capabilities that are predictable, maintainable, and verifiable.

## Core Objectives

The primary objective of this scaffold is to eliminate structural ambiguity in skill development. It achieves this through:
- **Architectural Standardization**: Establishing a unified directory hierarchy and file structure across all skills.
- **Workflow Automation**: Providing a systematic 7-stage process for skill generation, from mapping to final validation.
- **Automated Verification**: Utilizing a suite of validation scripts to ensure compliance with schemas, naming conventions, and frontmatter requirements.
- **Operational Flexibility**: Supporting both Human-in-the-Loop (HITL) for granular control and Autopilot modes for accelerated autonomous execution.

## Installation

To integrate this skill scaffold into your workspace, clone the repository into your designated skills directory. This ensures the agent can recognize and utilize the scaffold as a meta-skill.

### Integration Command

Execute the following command within the root of your workspace to place the skill in the appropriate directory:

```bash
git clone https://github.com/bewilderbeast24/ai-skills-skill_scaffold skill-scaffold
```

Note: It is recommended to perform this operation inside the `.agents/skills/` directory of your workspace to maintain organizational consistency.

## Project Architecture

The scaffold enforces a clean and predictable directory structure, which is essential for both human readability and agentic parsing.

| Directory / File | Responsibility |
| :--- | :--- |
| `SKILL.md` | The central definition file. It contains the skill's identity, metadata, core logic, and detailed workflow instructions. |
| `assets/` | Houses the structural standards and templates (e.g., `skill-standard.md`, `assets-standard.md`) used to generate new skills. |
| `references/` | Contains technical documentation, general guidelines, and progress-tracking checklists required for skill development. |
| `scripts/` | A repository of PowerShell-based validation tools designed to audit skill integrity and adherence to the scaffold. |

## Detailed Skill Usage Walkthrough

The `skill-scaffold` functions as a meta-skill. When invoked, it guides the developer through a multi-stage lifecycle to produce a fully realized skill.

### 1. Structure Mapping
The process begins by establishing the directory hierarchy for the new skill. The scaffold refers to `assets/general-guidelines/directory-standard.md` to plan the target layout based on the skill's intended complexity and purpose.

### 2. SKILL.md Generation and Validation
Based on the selected structure (sequential, conditional, selection, or iterative), the scaffold generates a `SKILL.md` file. This file is validated against project-specific schemas to ensure all required sections, such as the Overview, Workflow Sequence, and Core Operation Flow, are correctly implemented.

### 3. Assets Template Initialization
The scaffold populates the `assets/` directory of the new skill. This involves creating the necessary markdown files that define the detailed logic for each stage of the new skill's workflow, adhering to the `assets-standard.md` for the chosen structure.

### 4. References and Checklist Setup
To ensure traceability, the scaffold initializes the `references/` directory. A critical component is the generation of a skill-specific `checklist.md`, which serves as the primary instrument for tracking development progress.

### 5. Scripts and Utilities
Necessary validation scripts and utility tools are copied into the `scripts/` directory of the new skill. These scripts are tailored to the skill's requirements, ensuring it remains self-validating.

### 6. Comprehensive Validation
Before completion, the scaffold executes its internal validation suite:
- **Frontmatter Validation**: Verifies YAML metadata accuracy.
- **Schema Validation**: Checks structural integrity against project definitions.
- **Assets Validation**: Ensures all asset files are correctly formatted and located.
- **Naming Convention Validation**: Enforces strict adherence to file naming standards.
- **Checklist Validation**: Confirms that all development prerequisites have been documented.

### 7. Review and Handover
The final stage involves a comprehensive presentation of all generated artifacts. The developer reviews the directory tree and file contents. Upon formal approval, the skill is finalized and ready for deployment.

## Operational Modes

The scaffold supports two primary execution strategies to suit different development needs:

### Human-in-the-Loop (HITL)
By default, the scaffold operates in HITL mode. After each stage of the workflow, the agent provides a detailed summary of the work performed and waits for explicit user confirmation before proceeding. This mode is recommended for complex skills requiring high precision.

### Autopilot Execution
For developers confident in the workflow or for rapid prototyping, Autopilot mode can be enabled. In this mode, the agent autonomously progresses through the workflow stages, making best-fit decisions based on provided context and only pausing if it encounters critical ambiguity.

## Validation Suite Technical Details

The validation engine is built on PowerShell and provides rigorous auditing of the skill's state.

- `validate-frontmatter.ps1`: Audits the top-level YAML block for mandatory fields like name, description, and versioning.
- `validate-schemas.ps1`: Performs a deep structural analysis to ensure the skill's logic flows according to the scaffold's requirements.
- `validate-assets.ps1`: Checks for the existence and formatting of all stage-specific logic files.
- `validate-naming-convention.ps1`: Prevents organizational debt by enforcing a consistent naming scheme for all files and directories.
- `validate-checklist.ps1`: Programmatically verifies that the progress tracking checklist is initialized and consistent with the skill's scope.

## Development Standards

All development must align with the standards defined in the `references/` directory. This includes adhering to the `directory-standard.md` for file organization and the specific style guidelines for the target skill's implementation.

---
*Documentation updated for professional use and rigorous architectural compliance.*
