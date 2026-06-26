# SKILL.md Standard - Iterative

## Overview
An iterative skill repeats a core set of operations over a list of targets (files, symbols, directories, etc.) until a completion condition is met. This is ideal for batch processing or recursive tasks.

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
2. **Workflow Sequence**: A table describing the iterative loop stages.
3. **Pre-stage Checkpoint**: Specific instructions clarifying what actions require Human In The Loop (HITL) approval versus what the agent can do on Autopilot for this specific skill.
4. **Core Operation Flow**: Clear instructions on identifying targets, the looping logic, and exit conditions.
5. **Handover & Confirmation**: Completion criteria, final report format, and a directory tree visualization of the generated output.

## Workflow Pattern
| Stage | Description | Workflow | Input | Output |
| :--- | :--- | :--- | :--- | :--- |
| **1. Target Identification** | Gather the list of items to process. | Glob/Grep | Criteria | Target List |
| **2. Loop Initialization** | Set up counters or state for the iteration. | State Setup | Target List | State |
| **3. Core Operation** | Execute the primary logic on a single item. | Per-Item Task | State + Item | Result |
| **4. Completion Check** | Determine if more items remain or if exit condition is met. | Loop Logic | State | Loop Action |
| **5. Summary** | Provide a report of the iteration results. | Reporting | All Results | Final Report |

## Implementation Guidelines
1. **Target List Externalization**: Instruct the agent to save the results of `Target Identification` (e.g., a list of file paths) to a temporary JSON or text file. This prevents losing the "todo list" across multiple conversational turns.
2. **Stateful Progress Tracking**: The loop logic must include a mechanism for the agent to track its current position in the list. Instructions should require the agent to report progress at the end of each iteration (e.g., "Processed item 3 of 10").
3. **Checklist Integration**: Mandatory progress tracking via `.agents/skills-diary/<skill-name>/[<instance-name>]/checklist.md`. The agent MUST initialize the checklist before starting and "tick off" completed items as it reaches key milestones (Identification, Initialization, Summary).
4. **Batch Failure Resilience**: Define a clear error policy: "Continue on Error" (log and skip) or "Halt on Error" (stop the entire loop). This must be specified in the `Core Operation Flow`.
5. **Aggregate Output Generation**: For iterative tasks, the final output should be a consolidated report or a summary artifact (e.g., `summary.md` or a status table) rather than just a series of individual tool outputs.
6. **Loop Termination Integrity**: Explicitly define the exit condition (e.g., "When the target list is empty" or "When a specific symbol is found"). Ensure there is a safety break to prevent infinite loops if discovery logic is recursive.
