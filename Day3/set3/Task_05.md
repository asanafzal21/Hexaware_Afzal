# Task 05 - Prioritisation and Planning Poker Estimation

## Introduction

Prioritisation helps the team decide which features should be developed first. Business value and development effort are considered before selecting stories for a sprint.

## Business Value and Effort Scale

### Business Value

- **High:** Essential to the main patient or doctor workflow.
- **Medium:** Useful feature that improves the application experience.
- **Low:** Additional convenience that can be delivered later.

### Effort

Effort is estimated using relative story points rather than hours.

- **Low:** Simple and well-understood work.
- **Medium:** Requires moderate development and testing.
- **High:** More complex work or uncertainty.

## Prioritised Backlog

| User Story | Description | Business Value | Effort | Priority |
|---|---|---|---|---|
| US01 | View doctors | High | Low | Must Have |
| US02 | View available slots | High | Medium | Must Have |
| US03 | Book appointment | High | Medium | Must Have |
| US04 | Booking confirmation | High | Low | Must Have |
| US05 | View upcoming appointments | High | Low | Must Have |
| US06 | Reschedule appointment | High | Medium | Must Have |
| US07 | Cancel appointment | High | Low | Must Have |
| US08 | Cancellation confirmation | Medium | Low | Should Have |
| US09 | Appointment reminder | High | Medium | Must Have |
| US10 | Rescheduling notification | Medium | Low | Should Have |
| US11 | Cancellation notification | Medium | Low | Should Have |
| US12 | Set doctor availability | High | Medium | Must Have |
| US13 | Block unavailable slots | High | Medium | Must Have |
| US14 | View daily schedule | Medium | Low | Should Have |

## Planning Poker Story Point Values

The team uses the following estimation values:

**1, 2, 3, 5, 8, 13**

- **1:** Very simple story.
- **2:** Simple story with little complexity.
- **3:** Small story with some development effort.
- **5:** Medium complexity.
- **8:** Complex story.
- **13:** Very large or uncertain story that may need to be split.

## Estimated Backlog

| User Story | Description | Story Points |
|---|---|---:|
| US01 | View doctors | 2 |
| US02 | View available slots | 3 |
| US03 | Book appointment | 5 |
| US04 | Booking confirmation | 2 |
| US05 | View upcoming appointments | 2 |
| US06 | Reschedule appointment | 5 |
| US07 | Cancel appointment | 3 |
| US08 | Cancellation confirmation | 1 |
| US09 | Appointment reminder | 3 |
| US10 | Rescheduling notification | 2 |
| US11 | Cancellation notification | 2 |
| US12 | Set doctor availability | 5 |
| US13 | Block unavailable slots | 3 |
| US14 | View daily schedule | 3 |
| **Total** | | **41** |

## Planning Poker Process

1. The Product Owner explains the user story and its acceptance criteria.
2. Developers discuss the work and identify complexity or uncertainty.
3. Each developer privately selects a story point card.
4. Everyone reveals their estimate at the same time.
5. If estimates differ, the highest and lowest estimators explain their reasoning.
6. The team discusses the differences and votes again if needed.
7. The team agrees on a final estimate.

## Example of Planning Poker Discussion

**User Story:** US03 - Book Appointment

Example estimates:

- Developer 1: 3 points
- Developer 2: 5 points
- Developer 3: 8 points

**Discussion:**

- The 3-point estimate considered a basic booking flow.
- The 8-point estimate included checking slot availability again, preventing duplicate bookings and handling booking failures.
- After discussing the acceptance criteria, the team agrees that 5 points is a reasonable estimate.

**Final Estimate:** 5 Story Points.

*Note: These are illustrative estimates and discussion, not actual team votes.*

## Difference Between Story Points and Hours

| Story Points | Hours |
|---|---|
| Measure relative effort, complexity and uncertainty. | Measure the time spent or expected to complete work. |
| Do not represent a fixed amount of time. | Represent a duration such as 2 hours or 1 day. |
| Used to compare the size of different user stories. | Used for time planning and tracking. |
| Estimated collaboratively by the team. | Often estimated as a time duration. |

**Example:** A story estimated at 5 points does not mean it will take exactly 5 hours. It represents its relative size compared with other stories.

## Conclusion

The team prioritises high-value features such as booking, rescheduling and cancellation. The estimated product backlog contains **41 story points**. Story points help the team compare work based on complexity and uncertainty rather than treating every task as a fixed number of hours.
