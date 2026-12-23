# Task 05 - Planning Poker and Backlog Estimation

## Introduction

Planning Poker is an Agile estimation technique used by developers to estimate the effort and complexity of user stories.

## Story Point Values

The Fibonacci-based values used for estimation are **1, 2, 3, 5, 8, 13**.

- **1:** Very simple task.
- **2:** Simple task with little complexity.
- **3:** Small task with some effort.
- **5:** Medium complexity.
- **8:** Complex task requiring more effort.
- **13:** Very large or uncertain task.

## Estimated Product Backlog

| User Story | Description | Story Points |
|---|---|---:|
| US01 | Customer login | 3 |
| US02 | Select insurance policy | 2 |
| US03 | Enter incident details | 3 |
| US04 | Submit claim | 5 |
| US05 | Upload supporting documents | 5 |
| US06 | View uploaded documents | 2 |
| US07 | Replace incorrect documents | 3 |
| US08 | View submitted claims | 3 |
| US09 | Track claim status | 3 |
| US10 | View pending claim reason | 2 |
| US11 | Claim approval notification | 2 |
| US12 | Claim rejection notification | 2 |
| US13 | View settlement details | 3 |
| US14 | Settlement completion notification | 2 |
| **Total** | | **40** |

## Planning Poker Process

1. The Product Owner explains the user story.
2. Developers discuss the requirements.
3. Each developer independently selects a story point value.
4. All developers reveal their estimates together.
5. If estimates differ, the team discusses the reasons.
6. The team agrees on a final estimate.

## Outlier Discussion Example

**User Story:** US05 - Upload Supporting Documents

Example Planning Poker estimates:

- Developer 1: 3 points
- Developer 2: 5 points
- Developer 3: 8 points

**Discussion:**

- The developer who selected 3 considered only basic file uploading.
- The developer who selected 8 considered file size validation, file type validation and upload failure handling.
- The team discussed the additional requirements and agreed that 5 points was a reasonable estimate.

**Final Estimate:** 5 Story Points.

*Note: These are illustrative estimates and discussion, not actual team voting results.*

## Total Backlog Estimation by Epic

| Epic | Total Story Points |
|---|---:|
| Claim Registration | 13 |
| Document Upload | 10 |
| Claim Tracking | 8 |
| Settlement Notifications | 9 |
| **Total** | **40** |

## Conclusion

The total estimated product backlog size is **40 story points**. Planning Poker helps the team estimate work collaboratively and understand the complexity of each user story.
