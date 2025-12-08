
## Disclaimer
These datasets are publicly available from **Kaggle** and are used strictly for **educational and portfolio demonstration purposes only**.


The raw folder contains the original, unmodified dataset sourced directly from Kaggle. These files are uploaded to maintain data transparency and reproducibility of the project.

**Key Points:**

1. This data has not been cleaned or transformed.
2. Used as the base reference for all SQL cleaning operations.
3. Maintained to show the real-world raw data state.
4. All cleaned and processed versions are stored separately.

**Source:**
1. Dataset Source: Kaggle
2. Purpose: Educational & Portfolio use only
3. All rights belong to the original data provider

**Why Raw Data is Preserved?**

The raw dataset is preserved to demonstrate data integrity, transparency, and real-world workflow, where analysis always begins from unprocessed data. This also ensures the project is fully reproducible and auditable, reflecting industry best practices.


**File and Column Description**

1. Appointment File : 
    - appointment_id - Unique identifier for each patient appointment
    - patient_id - Unique identifier assigned to each patient
    - doctor_id - Unique identifier for the doctor handling the appointment
    - appointment_date - Date on which the appointment is scheduled
    - appointment_time - Time at which the patient’s appointment is scheduled
    - reason_for-visit - Medical reason or purpose of the patient’s visit
    - status - Current status of the appointment (e.g., Scheduled, Completed, Cancelled)

  2. Billing File :
     - bill_id - Unique identifier for each billing record
     - patient_id - Unique identifier of the patient associated with the bill
     - treatment_id - Unique identifier of the treatment for which the bill is generated
     - bill_date - Date on which the bill was issued
     - amount - Total monetary amount charged for the treatment
     - payment_method - Mode of payment used by the patient (e.g., Cash, Card, Insurance)
     - payment_status - Current status of the payment (e.g., Paid, Pending, Failed)

  3. Doctors File :
     - doctor_id - Unique identifier assigned to each doctor
     - first_name - First name of the doctor
     - last_name - Last name of the doctor
     - specialisation - Medical specialization or department of the doctor
     - phone_number - Contact phone number of the doctor
     - years_of_experience - Total number of years of professional medical experience
     - hospital_branch - Hospital branch or location where the doctor is assigned 
     - email - Official email address of the doctor

  4. Patients File :
     - patient_id - Unique identifier assigned to each patient
     - first_name - First name of the patient
     - last_name - Last name of the patient
     - gender - Gender of the patient
     - date_of_birth - Date of birth of the patient
     - contact_number - Primary contact phone number of the patient
     - address - Residential address of the patient
     - registration_no - Hospital registration number of the patient
     - insurance_provider - Name of the patient’s insurance provider
     - insurance_number - Unique insurance policy number of the patient
     - email - Email address of the patient

  5. Treatment File :
     - treatment_id - Unique identifier assigned to each treatment record
     - appointment_id - Unique identifier of the appointment linked to the treatment
     - treatment_type - Type or category of medical treatment provided
     - description  - Brief details or notes about the treatment performed
     - cost - Monetary cost associated with the treatment
     - treatment_date - Date on which the treatment was administered

  6. Personal_detail File :
     - age - Age of the patient in years
     - bmi - Body Mass Index of the patient, indicating body fat level
     - children - Number of dependent children covered under the patient
     - smoker - Indicates whether the patient is a smoker (Yes/No)
     - region - Geographical region of the patient
     - charges - Total medical charges incurred by the patient
