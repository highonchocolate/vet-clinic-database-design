--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T4-mns-alter.sql

--Student ID:34168311
--Student Name: Ankit Maheskumar
--Unit Code: FIT9132
--Applied Class No: 5

/* Comments for your marker:


4b) We need a many to many relationship between patient and emergency contact to satisfy the condistion given in the question, therefore we can add an associative entity to ensure this.

*/

--4(a)
select * from patient; --displays table before changes
--desc patient;--displays table structure before changes
ALTER TABLE patient ADD total_appointments NUMBER(5);

desc patient;

UPDATE patient p
SET
    total_appointments = (
        SELECT
            COUNT(*)
        FROM
            appointment a
        WHERE
            p.patient_no = a.patient_no
    );
select * from patient; --displays table after changes
--4(b)
DROP SEQUENCE patient_emergency_contact_seq;

CREATE SEQUENCE patient_emergency_contact_seq START WITH 100 INCREMENT BY 5;

DROP TABLE patient_emergency_contact CASCADE CONSTRAINTS;

CREATE TABLE patient_emergency_contact
    AS
        (
            SELECT
                patient_emergency_contact_seq.NEXTVAL AS pec_id,
                patient_no                            AS patient_no,
                ec_id                                 AS ec_id
            FROM
                patient
        );



COMMENT ON COLUMN patient_emergency_contact.pec_id IS
    'Patient emergency contact id (unique for each p_ec relation.)
';
COMMENT ON COLUMN patient_emergency_contact.patient_no IS
    'Patient number (unique for each patient)
';
COMMENT ON COLUMN patient_emergency_contact.ec_id IS
    'Patient emergency contact identifier
';

ALTER TABLE patient_emergency_contact ADD (
    CONSTRAINT patient_emergency_contact_pk PRIMARY KEY ( pec_id ),
    CONSTRAINT patient_emergency_contact_uq UNIQUE ( patient_no,
                                                     ec_id )
);

ALTER TABLE patient_emergency_contact ADD (
    CONSTRAINT patient_patient_emergency_contact FOREIGN KEY ( patient_no )
        REFERENCES patient ( patient_no ),
    CONSTRAINT emergency_contact_patient_emergency_contact FOREIGN KEY ( ec_id )
        REFERENCES emergency_contact ( ec_id )
);

select * from patient_emergency_contact; --displays table patient emergency contact.

ALTER TABLE patient DROP COLUMN ec_id;

select * from patient; --displays table patient after dropping column ec_id
--4(c)
DROP TABLE nurse_training CASCADE CONSTRAINTS;

CREATE TABLE nurse_training (
    trainee_nurseno    NUMBER(3) NOT NULL,
    trainee_nursefname VARCHAR2(30),
    trainee_nurselname VARCHAR2(30),
    trainer_nurseno    NUMBER(3) NOT NULL,
    trainer_nursefname VARCHAR2(30),
    trainer_nurselname VARCHAR2(30),
    start_datetime     DATE,
    end_datetime       DATE,
    training_desc      VARCHAR(80)
);

COMMENT ON COLUMN nurse_training.trainee_nurseno IS
    'Nurse number of the nurse who underwent the training
';

COMMENT ON COLUMN nurse_training.trainee_nursefname IS
    'First name of the nurse who underwent the training
';

COMMENT ON COLUMN nurse_training.trainee_nurselname IS
    'Last name of the nurse who underwent the training
';

COMMENT ON COLUMN nurse_training.trainer_nurseno IS
    'Nurse number of the nurse who gave the training
';

COMMENT ON COLUMN nurse_training.trainer_nursefname IS
    'First name of the nurse who gave the training
';

COMMENT ON COLUMN nurse_training.trainer_nurselname IS
    'Last name of the nurse who underwent the training
';

COMMENT ON COLUMN nurse_training.start_datetime IS
    'Start Date and time of the training
';

COMMENT ON COLUMN nurse_training.end_datetime IS
    'End Date and time of the training
';

COMMENT ON COLUMN nurse_training.training_desc IS
    'Description of the training
';

ALTER TABLE nurse_training ADD (
    CONSTRAINT nurse_training_pk PRIMARY KEY ( trainee_nurseno,
                                               start_datetime )
);

ALTER TABLE nurse_training ADD (
    CONSTRAINT nurse_trainee_nurseno_fk FOREIGN KEY ( trainee_nurseno )
        REFERENCES nurse ( nurse_no ),
    CONSTRAINT nurse_trainer_nurseno_fk FOREIGN KEY ( trainer_nurseno )
        REFERENCES nurse ( nurse_no )
);

desc nurse_training;

