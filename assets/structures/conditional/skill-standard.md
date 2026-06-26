# SKILL.md Standard - Conditional

## Overview
A conditional skill includes decision points that determine which stages or actions are executed. This is suitable for tasks where the path depends on user input, environment state, or intermediate discovery.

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
2. **Workflow Sequence**: A table indicating mandatory and conditional stages.
3. **Pre-stage Checkpoint**: Specific instructions clarifying what actions require Human In The Loop (HITL) approval versus what the agent can do on Autopilot for this specific skill.
4. **Core Operation Flow**: Step-by-step logic with clear branching/decision points.
5. **Handover & Confirmation**: Completion criteria and a directory tree visualization of the generated output.

## Workflow Pattern
| Stage | Description | Logic | Input | Output |
| :--- | :--- | :--- | :--- | :--- |
| **1. Research/Discovery** | Analyze context to determine which path to take. | Always | Context | Path Decision |
| **2. Path Selection** | Choose the appropriate sub-workflow. | Logic-based | Path Decision | Selected Route |
| **3. Variable Stages** | Execute stages relevant to the selected path. | Conditional | Selected Route | Assets |
| **4. Convergence/Validation** | Merge paths for final verification. | Always | Assets | Final output |

## Implementation Guidelines
1. **Explicit Decision Gateways**: The transition from 'Research' to 'Execution' must be marked by a formal "Decision Point" in the instructions. Use bold headers like `### Decision Point: [Logic Name]` to clarify the fork in the road.
2. **Checklist Integration**: Mandatory progress tracking via `.agents/skills-diary/<skill-name>/[<instance-name>]/checklist.md`. The agent MUST initialize the checklist before starting and "tick off" completed items after each decision point or stage.
3. **Path Exhaustion**: Ensure every possible outcome of a research stage is accounted for. If a condition is met that doesn't fit a primary path, provide a "Default" or "Fallback" path to prevent the agent from stalling.
4. **Context Carrying**: Clearly define which pieces of information must be "carried over" from the research stage to the specific conditional branch to ensure the agent has the necessary context for specialized execution.
5. **Visual Table Markers**: In the `Workflow Sequence` table, use a suffix like `(Conditional)` or `[Optional]` for stages that may not be executed, and include a footnote explaining the condition for each.
6. **State Reset**: If a conditional path fails, include instructions on how to return to the last "Stable Decision Point" to attempt an alternative path if applicable.
