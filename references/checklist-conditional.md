# Checklist: Conditional Skill Scaffolding

## Stage 1: Structure Mapping
- [ ] Establish target skill directory hierarchy.
- [ ] Verify `directory-standard.md` adherence.

## Stage 2: SKILL.md Validation (Conditional)
- [ ] Frontmatter included (name, description).
- [ ] Section: Skill Overview.
- [ ] Section: Workflow Sequence (Mandatory vs Conditional stages).
- [ ] Section: Pre-stage Checkpoint.
- [ ] Section: Core Operation Flow (Branching/Decision points).
- [ ] Section: Handover & Confirmation.
- [ ] **Explicit Decision Gateways**: formal "Decision Point" headers used.
- [ ] **Path Exhaustion**: All research outcomes accounted for (including Fallback).
- [ ] **Context Carrying**: Information transfer between branches defined.

## Stage 3: assets/ Template Validation (Conditional)
- [ ] Naming pattern `NN-verb-noun.md` followed.
- [ ] Header hierarchy: `# Step: NN-slug`.
- [ ] Sections: Description, Purpose, Pre-stage Checkpoint.
- [ ] Sections: Workflow (Process, Output Format).
- [ ] Sections: Post-stage Checkpoint (VC, HITL, Autopilot).

## Stage 4: references/ Template Validation
- [ ] `checklist.md` generated in `references/`.
- [ ] `output_formats/` templates generated if needed.

## Stage 5: scripts/ Template Validation
- [ ] Required utility scripts created.
- [ ] Script headers follow standard.

## Stage 6: Validation
- [ ] Run `validate-frontmatter.ps1`.
- [ ] Run `validate-schemas.ps1`.

## Stage 7: Review & Handover
- [ ] Final artifacts presented to user.
- [ ] User approval obtained.
