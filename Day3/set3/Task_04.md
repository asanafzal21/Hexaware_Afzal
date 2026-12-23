# Task 04 - Acceptance Criteria for Booking and Cancellation

## Introduction

Acceptance criteria describe the conditions that must be satisfied for a user story to be accepted. The Given / When / Then format explains the starting situation, user action and expected result.

## US01: View List of Doctors

**User Story:** As a patient, I want to view the list of doctors so that I can choose a doctor.

### Scenario 1: Doctors Are Available

- **Given:** The patient has opened the appointment application.
- **When:** The patient selects the doctor list.
- **Then:** The application displays the available doctors and their basic details.

### Scenario 2: No Doctors Available

- **Given:** The patient opens the doctor list.
- **When:** No doctors are available for the selected search criteria.
- **Then:** The application displays a message that no doctors are currently available.

## US02: View Available Appointment Slots

**User Story:** As a patient, I want to view available appointment slots for a doctor so that I can select a suitable time.

### Scenario 1: Available Slots Displayed

- **Given:** The patient has selected a doctor and a date.
- **When:** The patient opens the available slots.
- **Then:** The application displays the slots that are available for that doctor on that date.

### Scenario 2: No Slots Available

- **Given:** The patient has selected a doctor and a date.
- **When:** There are no available appointment slots.
- **Then:** The application displays a message and allows the patient to choose another date.

## US03: Book an Appointment

**User Story:** As a patient, I want to book an available appointment slot so that I can schedule a consultation.

### Scenario 1: Successful Booking

- **Given:** The patient is logged in and has selected an available doctor and time slot.
- **When:** The patient confirms the booking.
- **Then:** The application creates the appointment and displays the booking confirmation with its details.

### Scenario 2: Slot Already Taken

- **Given:** The patient has selected a slot that was available when displayed.
- **When:** Another patient books that slot before the first patient confirms.
- **Then:** The application prevents duplicate booking, displays a message that the slot is no longer available and asks the patient to select another slot.

### Scenario 3: Required Information Missing

- **Given:** The patient is on the booking confirmation page.
- **When:** The patient attempts to book without providing required information.
- **Then:** The application highlights the missing information and does not complete the booking.

## US07: Cancel an Appointment

**User Story:** As a patient, I want to cancel an upcoming appointment so that the slot can be made available to others.

### Scenario 1: Successful Cancellation

- **Given:** The patient has an upcoming appointment that can be cancelled.
- **When:** The patient selects Cancel Appointment and confirms the action.
- **Then:** The application changes the appointment status to Cancelled and displays a cancellation confirmation.

### Scenario 2: Cancellation Not Allowed

- **Given:** The patient has an appointment that is no longer eligible for cancellation according to hospital policy.
- **When:** The patient attempts to cancel the appointment.
- **Then:** The application displays a message explaining that the appointment cannot be cancelled.

### Scenario 3: Patient Does Not Confirm Cancellation

- **Given:** The patient selects Cancel Appointment.
- **When:** The patient chooses not to confirm the cancellation.
- **Then:** The application keeps the appointment active and does not cancel it.

## Conclusion

These acceptance criteria help verify the booking and cancellation features. They also cover important edge cases, including a slot being taken by another patient before booking is confirmed.
