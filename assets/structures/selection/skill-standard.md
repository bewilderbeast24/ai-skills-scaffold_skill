# SKILL.md Standard - Selection

## Overview
A selection skill allows the user to pick from multiple alternative sub-skills or "modes" at the beginning of the interaction. This is ideal for multi-purpose tools that have distinct use cases.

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
2. **Workflow Sequence**: A table mapping global and mode-specific stages.
3. **Pre-stage Checkpoint**: Specific instructions clarifying what actions require Human In The Loop (HITL) approval versus what the agent can do on Autopilot for this specific skill.
4. **Core Operation Flow**: Clear instructions for the selection stage and subsequent mode-specific paths.
5. **Handover & Confirmation**: Completion criteria and a directory tree visualization of the generated output.

## Workflow Pattern
| Stage | Description | Workflow | Input | Output |
| :--- | :--- | :--- | :--- | :--- |
| **1. Mode Selection** | Present options to the user and capture choice. | User Choice | Options | Selected Mode |
| **2. Context Setup** | Load configurations/assets for the chosen mode. | Asset Loading | Selected Mode | Context |
| **3. Specialized Workflow** | Execute the logic specific to the selected mode. | Mode Logic | Context | Results |
| **4. Outcome** | Finalize based on mode-specific criteria. | Finalization | Results | Final Output |

## Implementation Guidelines
1. **Structured Bootstrap**: The `Mode Selection` stage must use a standardized interactive tool call (e.g., `ask_user` with `type: 'choice'`) to ensure the user's intent is captured as a machine-readable value before proceeding.
2. **Checklist Integration**: Mandatory progress tracking via `.agents/skills-diary/<skill-name>/[<instance-name>]/checklist.md`. The agent MUST initialize the checklist before starting and "tick off" completed items as it transitions through global and mode-specific stages.
3. **Modular Asset Mapping**: For each selection mode, define a specific sub-folder in `assets/` (e.g., `assets/modes/mode-a/`) and instruct the agent to only load assets from the selected folder.
4. **Shared vs. Specialized Segregation**: Group all "Global" stages (setup, common validation, reporting) together. Use clear sub-headers in the `Core Operation Flow` for each mode (e.g., `## Execution: Mode [Name]`) to prevent logic bleed.
5. **Selection Persistence**: Instructions should mandate saving the selected mode into the agent's internal state or a temporary file to ensure consistency if the workflow requires multiple turns.
6. **Scope Guardrails**: Explicitly state that if Mode A is selected, the agent MUST NOT utilize logic or assets defined for Mode B, even if they appear relevant during discovery.
