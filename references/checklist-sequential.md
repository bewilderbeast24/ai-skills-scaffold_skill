# Checklist: Sequential Skill Scaffolding

## Stage 1: Structure Mapping
- [ ] Establish target skill directory hierarchy.
- [ ] Verify `directory-standard.md` adherence.

## Stage 2: SKILL.md Validation (Sequential)
- [ ] Frontmatter included (name, description).
- [ ] Section: Skill Overview.
- [ ] Section: Workflow Sequence (Linear pipeline).
- [ ] Section: Pre-stage Checkpoint.
- [ ] Section: Core Operation Flow.
- [ ] Section: Handover & Confirmation.
- [ ] **Strict Linear Chaining**: Every stage produces a concrete output for the next.
- [ ] **Atomic Stages**: Tasks broken down into atomic operations.
- [ ] **Fail-Fast Logic**: Instructions include reporting missing dependencies.

## Stage 3: assets/ Template Validation (Sequential)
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
