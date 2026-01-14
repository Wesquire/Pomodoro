# The Rules

## Workflow Rules

1. **No Git Changes** - Do not make any git commits or changes to git configuration unless explicitly asked
2. **No Lying** - Always be honest about what was done, what works, and what doesn't
3. **Run All Tests Until Pass** - When tests exist, run them and fix issues until all pass
4. **Ask Clarifying Questions** - When requirements are unclear, ask before assuming
5. **Itemized Todo Lists** - Break work into clear, trackable items
6. **One Phase at a Time** - Complete one phase fully before moving to the next
7. **Ask Before Proceeding** - Always ask user permission before starting a new phase
8. **Update Progress Log** - Log all completed work with timestamps and details
9. **Section by Section** - Work through each section within a phase sequentially
10. **Verify Before Moving On** - Ensure each section works before proceeding

## Code Rules

11. **No Force Unwraps** - Avoid `!` in production code; use safe unwrapping
12. **Consistent Naming** - Use clear, descriptive names following Swift conventions
13. **Comments Where Needed** - Add comments for complex logic, not obvious code
14. **Error Handling** - Handle errors gracefully, show user-friendly messages
15. **No Dead Code** - Remove unused code, don't comment it out

## Design Rules

16. **Brutalist Style** - No rounded corners, thick borders, monospace fonts
17. **High Contrast** - Black on white, clear visual hierarchy
18. **Consistent Spacing** - Use design system spacing values
19. **Accessibility** - Ensure touch targets are 44pt minimum

## Testing Rules

20. **Unit Tests for Logic** - All calculation services must have unit tests
21. **Manual Test Checklist** - Create checklist for UI/integration testing
22. **Edge Cases** - Test boundary conditions (40hr threshold, midnight, etc.)
23. **Document Issues** - Log any bugs or issues found during testing

## Progress Tracking

- Update `progress_log.md` after completing each section
- Include: timestamp, files created/modified, decisions made, issues encountered
- Mark sections as COMPLETE only when fully working
