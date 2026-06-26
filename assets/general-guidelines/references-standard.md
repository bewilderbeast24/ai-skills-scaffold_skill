# `references/`

This document outlines the standards for creating and maintaining each file within the `references/` directory to ensure uniformity, predictability, and ease of use.

## Standards

### Naming Convention

- All files must be named in `kebab-case`.

### Composition

Every skill must include the following files in `references/`:
  
  - `checklist.md`: To track progress of the skill execution through the stages it works through. It MUST be structured into logical Phases or Stages (e.g., `## Phase 1: Research Planning`) corresponding to the steps laid out in `assets/` directory. Each sub-stage or task to be carried out under that phase must be represented as a markdown checkbox (`- [ ]`).
    
  - `output-formats/<stage-output>.md`: Whenever a stage in `assets/` directory requries an output to be generated in markdown, a standard template for such output containing relevant headers and sub-headers along with rigid requirements of content to be included there in, as an example file. Each such file shall be named with the same name as respective stage's output file.

  - Any other skill-specific templates or examples.