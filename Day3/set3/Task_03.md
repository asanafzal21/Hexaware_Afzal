# Task 03 - INVEST Review and Story Improvement

## INVEST Criteria

INVEST is a checklist used to evaluate the quality of Agile user stories.

- **Independent:** The story can be developed with minimal dependency on other stories.
- **Negotiable:** The implementation details can be discussed by the team.
- **Valuable:** The story provides value to a patient, doctor or hospital.
- **Estimable:** The team can understand and estimate the effort.
- **Small:** The story is small enough to complete within a sprint.
- **Testable:** Clear conditions exist to verify that the story works.

## INVEST Review

| User Story | I | N | V | E | S | T |
|---|---|---|---|---|---|---|
| US01 - View doctors | Yes | Yes | Yes | Yes | Yes | Yes |
| US02 - View available slots | Yes | Yes | Yes | Yes | Yes | Yes |
| US03 - Book appointment | Yes | Yes | Yes | Yes | Yes | Yes |
| US04 - Booking confirmation | Yes | Yes | Yes | Yes | Yes | Yes |
| US05 - View upcoming appointments | Yes | Yes | Yes | Yes | Yes | Yes |
| US06 - Reschedule appointment | Yes | Yes | Yes | Yes | Yes | Yes |
| US07 - Cancel appointment | Yes | Yes | Yes | Yes | Yes | Yes |
| US08 - Cancellation confirmation | Yes | Yes | Yes | Yes | Yes | Yes |
| US09 - Appointment reminder | Yes | Yes | Yes | Yes | Yes | Yes |
| US10 - Rescheduling notification | Yes | Yes | Yes | Yes | Yes | Yes |
| US11 - Cancellation notification | Yes | Yes | Yes | Yes | Yes | Yes |
| US12 - Set doctor availability | Yes | Yes | Yes | Yes | Yes | Yes |
| US13 - Block unavailable slots | Yes | Yes | Yes | Yes | Yes | Yes |
| US14 - View daily schedule | Yes | Yes | Yes | Yes | Yes | Yes |

## Stories That Need Improvement

### Example 1: Booking an Appointment

**Original Story:**

As a patient, I want to find a doctor, view available slots, book an appointment and receive reminders so that I can manage my healthcare visits.

**Problem:**

This story combines several separate outcomes. It is difficult to estimate and test as one story.

**Rewritten Vertical Stories:**

1. As a patient, I want to view the list of doctors so that I can choose a doctor.
2. As a patient, I want to view available appointment slots for a doctor so that I can select a suitable time.
3. As a patient, I want to book an available appointment slot so that I can schedule a consultation.
4. As a patient, I want to receive a booking confirmation so that I know my appointment has been scheduled.

### Example 2: Appointment Management

**Original Story:**

As a patient, I want to manage all my appointments so that I can make changes whenever needed.

**Problem:**

The phrase "manage all my appointments" is broad and does not describe a specific, testable action.

**Rewritten Vertical Stories:**

1. As a patient, I want to reschedule an appointment to an available slot so that I can change the consultation time.
2. As a patient, I want to cancel an upcoming appointment so that the slot can be made available to others.

## Why Vertical Slicing Is Used

Vertical slicing divides a large requirement into smaller stories that each deliver a complete user-visible outcome. For example, booking an appointment is a complete feature that can be developed and tested without splitting it into separate frontend, backend and database stories.

## Conclusion

The INVEST review helps the team identify unclear or oversized stories. Rewriting them as small, independent and testable stories improves backlog quality and sprint planning.
