# AI Agent Skill Scaffold

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A standardized template and enforcement engine for building high-quality **AI Agent skills**. This scaffold provides the architectural blueprint, validation tooling, and documentation standards required to create consistent, professional-grade skills for any agentic environment.

## Overview

This repository serves as a contract for skill development. It allows you to:
- **Create** new skills from a proven architectural baseline.
- **Update and Edit** existing skills to maintain alignment with evolving standards.
- **Validate** skill integrity using automated PowerShell testing suites.
- **Enforce** structural consistency across your entire skill library.

## Project Structure

A clean, predictable directory structure is at the heart of every robust AI skill:

| Path | Description |
| :--- | :--- |
| `SKILL.md` | **The Core.** Contains the skill's identity, instructions, and logic. |
| `assets/` | Visual assets, icons, and media required by the skill. |
| `references/` | Technical documentation, research, and external resources. |
| `scripts/` | Automated validation and utility tools. |

## Validation Suite

Maintain high standards with built-in validation scripts. These tools ensure every skill conforms to the scaffold before deployment:

- `validate-assets.ps1`: Ensures all required visual assets are present and correctly formatted.
- `validate-checklist.ps1`: Confirms that the `SKILL.md` checklist is fully satisfied.
- `validate-frontmatter.ps1`: Validates the YAML frontmatter for metadata accuracy.
- `validate-naming-convention.ps1`: Enforces strict file and directory naming standards.
- `validate-schemas.ps1`: Performs deep structural validation against the project schema.

## Getting Started

### Prerequisites
- An AI CLI or Agent environment (e.g., Gemini CLI, Claude, Codex, etc.).
- PowerShell 7+ (required for running validation scripts).

### Installation
Clone this repository to use as a base for your next skill:

```bash
git clone https://github.com/bewilderbeast24/ai-skills-skill_scaffold.git skill-scaffold
cd skill-scaffold
```

## Usage

1. **Initialize:** Use the contents of this repository as the starting point for a new skill directory.
2. **Develop:** Author your logic within `SKILL.md`, following the embedded prompts.
3. **Verify:** Run the scripts in the `scripts/` directory to catch errors early and ensure compliance.
4. **Deploy:** Integrate your validated skill into your preferred AI Agent environment.

---

*Built for the AI Agent community.*
