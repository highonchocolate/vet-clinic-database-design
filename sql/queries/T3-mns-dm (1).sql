--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T3-mns-dm.sql

--Student ID:34168311
--Student Name: Ankit Maheskumar    
--Unit Code:FIT9132
--Applied Class No:5

/* Comments for your marker:




*/


--3(a)
DROP SEQUENCE emergency_contact_seq;

CREATE SEQUENCE emergency_contact_seq START WITH 100 INCREMENT BY 5;

DROP SEQUENCE patient_seq;

CREATE SEQUENCE patient_seq START WITH 100 INCREMENT BY 5;

DROP SEQUENCE appointment_seq;

CREATE SEQUENCE appointment_seq START WITH 100 INCREMENT BY 5;

--3(b)
INSERT INTO emergency_contact VALUES (
    emergency_contact_seq.NEXTVAL,
    'Jonathan',
    'Robey',
    '0412523122'
);

INSERT INTO patient VALUES (
    patient_seq.NEXTVAL,
    'Laura',
    'Robey',
    'Sandown',
    'Melbourne',
    'VIC',
    '3000',
    '22/Feb/2011',
    '0412523122',
    'jonathan.robey@gmail.com',
    emergency_contact_seq.CURRVAL
);
INSERT INTO patient VALUES (
    patient_seq.NEXTVAL,
    'Lachlan',
    'Robey',
    'Sandown',
    'Melbourne',
    'VIC',
    '3000',
    '22/Feb/2011',
    '0412523122',
    'jonathan.robey@gmail.com',
    emergency_contact_seq.CURRVAL
);

INSERT INTO appointment VALUES (
    appointment_seq.NEXTVAL,
    TO_DATE('04/SEP/2023 15:30', 'DD/MON/YYYY HH24:MI'),
    (
        SELECT
            provider_roomno
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    'S',
    (
        SELECT
            patient_no
        FROM
            patient
        WHERE
                patient_fname = 'Laura'
            AND patient_lname = 'Robey'
    ),
    (
        SELECT
            provider_code
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    (
        SELECT
            nurse_no
        FROM
            nurse
        WHERE
                upper(nurse_fname) = upper('Chelsea')
            AND upper(nurse_lname) = upper('Ford')
    ),
    NULL
);

INSERT INTO appointment VALUES (
    appointment_seq.NEXTVAL,
    TO_DATE('04/SEP/2023 16:00', 'DD/MON/YYYY HH24:MI'),
    (
        SELECT
            provider_roomno
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    'S',
    (
        SELECT
            patient_no
        FROM
            patient
        WHERE
                patient_fname = 'Lachlan'
            AND ec_id=(select ec_id from emergency_contact where ec_fname='Jonathan' and ec_lname='Robey')
    ),
    (
        SELECT
            provider_code
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    (
        SELECT
            nurse_no
        FROM
            nurse
        WHERE
                upper(nurse_fname) = upper('Chelsea')
            AND upper(nurse_lname) = upper('Ford')
    ),
    NULL
);


--3(c)
INSERT INTO appointment VALUES (
    appointment_seq.NEXTVAL,
    (
        SELECT
            appt_datetime
        FROM
            appointment
        WHERE
            patient_no = (
                SELECT
                    patient_no
                FROM
                    patient
                WHERE
                        patient_fname = 'Lachlan'
                    AND ec_id=(select ec_id from emergency_contact where ec_fname='Jonathan' and ec_lname='Robey')
            )
    ) + 10,
    (
        SELECT
            provider_roomno
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    'S',
    (
        SELECT
            patient_no
        FROM
            patient
        WHERE
                patient_fname = 'Lachlan'
            AND ec_id=(select ec_id from emergency_contact where ec_fname='Jonathan' and ec_lname='Robey')
    ),
    (
        SELECT
            provider_code
        FROM
            provider
        WHERE
                upper(provider_fname) = upper('Bruce')
            AND upper(provider_lname) = upper('STRIPLIN')
    ),
    (
        SELECT
            nurse_no
        FROM
            nurse
        WHERE
            upper(nurse_fname) = upper('Katie')
    ),
    (
        SELECT
            appt_no
        FROM
            appointment
        WHERE
            patient_no = (
                SELECT
                    patient_no
                FROM
                    patient
                WHERE
                        patient_fname = 'Lachlan'
                    AND ec_id=(select ec_id from emergency_contact where ec_fname='Jonathan' and ec_lname='Robey')
            )
    )
);

--3(d)
UPDATE appointment
SET
    appt_datetime = appt_datetime+4
WHERE
    appt_no = (
        SELECT
            MAX(appt_no)
        FROM
            appointment
        WHERE
            patient_no = (
                SELECT
                    patient_no
                FROM
                    patient
                WHERE
                        patient_fname = 'Lachlan'
                    AND ec_id=(select ec_id from emergency_contact where ec_fname='Jonathan' and ec_lname='Robey')
            )
    );
    
--3(e)

DELETE FROM appointment
WHERE
        provider_code = (
            SELECT
                provider_code
            FROM
                provider
            WHERE
                    upper(provider_fname) = upper('Bruce')
                AND upper(provider_lname) = upper('STRIPLIN')
        )
    AND appt_datetime >= TO_DATE('15/SEP/2023 00:00', 'DD/MON/YYYY HH24:MI')
    AND appt_datetime <= TO_DATE('22/SEP/2023 23:59', 'DD/MON/YYYY HH24:MI');
    
COMMIT;    

