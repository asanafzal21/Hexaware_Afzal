# Task 6 – Sprint Retrospective and Definition of Done Pipeline Mapping

A sprint retrospective is a meeting conducted at the end of a sprint to identify improvements for the next sprint.

## 1. What went well?
- Team members communicated regularly through daily stand-ups.
- Registration and login functionality were completed successfully.
- Developers and testers collaborated effectively.
- The team discussed the new refund requirement and adjusted the sprint scope.

## 2. What needs improvement?
- Backend API documentation should be shared earlier.
- Database configuration issues should be resolved sooner.
- New business requirements should be discussed with the team before changing sprint scope.
- Testing should start as soon as development tasks are ready.

## 3. Retrospective action items

| Action Item | Owner | Expected Result |
|---|---|---|
| Share API documentation before development starts | Backend Developer | Reduce integration delays |
| Conduct early testing and resolve defects | Tester | Improve software quality |

## 4. Definition of Done (DoD)
A user story is considered Done only when it meets the agreed quality requirements.

- Code is implemented successfully.
- Code follows project coding standards.
- Unit and integration tests pass.
- Code review is completed.
- No critical bugs remain.
- Changes are merged into the main branch.

## 5. Mapping DoD to Build Pipeline

| Pipeline Stage | Activities | Definition of Done Check |
|---|---|---|
| Build | Compile the application and generate build artifacts | Application builds successfully |
| Test | Run unit tests and integration tests | All required tests pass |
| Review | Review code and check coding standards | Code review is approved |
| Merge | Merge approved changes into the main branch | Changes are successfully merged |

## Pipeline flow

```text
Developer Writes Code
        |
        v
     BUILD
        |
        v
      TEST
        |
        v
     REVIEW
        |
        v
      MERGE
        |
        v
 Feature Completed
```

## Conclusion
Mapping the Definition of Done to the build pipeline ensures that every feature is built, tested, reviewed and merged before it is considered complete. It improves code quality, reduces defects and makes the development process more reliable.
