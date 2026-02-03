--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T2-mns-select.sql

--Student ID: 34168311
--Student Name: Ankit Maheskumar
--Unit Code: FIT9132
--Applied Class No: 6

/* Comments for your marker:



*/
--select * from mns.appointment
/*2(a)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT
    *
FROM
    mns.item
WHERE
        item_stock >= 50
    AND lower(item_desc) LIKE '%composite%'
ORDER BY
    item_stock DESC,
    item_id;


/*2(b)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
--select * from mns.provider;
SELECT
    provider_code,
    provider_title
    || '. '
    || provider_fname
    || ' '
    || provider_lname AS provider_name
FROM
    mns.provider
WHERE
    spec_id = (
        SELECT
            spec_id
        FROM
            mns.specialisation
        WHERE
            upper(spec_name) = 'PAEDIATRIC DENTISTRY'
    )
ORDER BY
    provider_lname,
    provider_lname,
    provider_code;


/*2(c)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT
    service_code,
    service_desc,
    lpad(to_char(service_stdfee, '$9999.99'),
         14,
         ' ') AS service_stdfee
FROM
    mns.service
WHERE
    service_stdfee > (
        SELECT
            AVG(service_stdfee)
        FROM
            mns.service
    )
ORDER BY
    service_stdfee DESC,
    service_code;


/*2(d)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT
    a.appt_no,
    a.appt_datetime,
    a.patient_no,
    (
        SELECT
            patient_fname
            || ' '
            || patient_lname
        FROM
            mns.patient p
        WHERE
            a.patient_no = p.patient_no
    )         AS patient_name,
    lpad(to_char(SUM(s.apptserv_fee) + nvl(SUM(s.apptserv_itemcost),
                                           0),
                 '$9990.99'),
         15,
         ' ') AS appt_total_cost
FROM
    mns.appointment a
    LEFT JOIN mns.appt_serv   s
    ON a.appt_no = s.appt_no
GROUP BY
    a.appt_no,
    a.appt_datetime,
    a.patient_no
ORDER BY
    appt_total_cost DESC,
    a.appt_no;

/*2(e)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT
    *
FROM
    mns.service;

SELECT
    *
FROM
    mns.appt_serv;

SELECT
    service_code,
    service_desc,
    lpad(to_char(service_stdfee,'$9990.99'),14,' ') as service_stdfee,
    lpad(to_char(nvl(((
        SELECT
            AVG(apptserv_fee)
        FROM
            mns.appt_serv a
        WHERE
            a.service_code = s.service_code
    ) - service_stdfee),
                     0),
                 '$9990.99'),
         20,
         ' ') AS service_differential
FROM
    mns.service s;

/*2(f)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT
    patient_no,
    COUNT(appt_prior_apptno)
FROM
    mns.appointment
GROUP BY
    patient_no;

SELECT
    patient_no,
    patient_fname
    || ' '
    || patient_lname                                            AS patient_name,
    ( to_char(sysdate, 'yyyy') - to_char(patient_dob, 'yyyy') ) AS current_age,
    (
        SELECT
            COUNT(*)
        FROM
            mns.appointment a
        WHERE
            p.patient_no = a.patient_no
    )                                                           AS numappts,
    lpad(to_char(nvl(((
        SELECT
            COUNT(appt_prior_apptno)
        FROM
            mns.appointment a
        WHERE
            a.patient_no = p.patient_no
    ) /(
        SELECT
            COUNT(*)
        FROM
            mns.appointment a
        WHERE
            p.patient_no = a.patient_no
    )),
                     0) * 100,
                 '00.0'),
         9,
         ' ')
    || '%'                                                      AS followups
FROM
    mns.patient p;

/*2(g)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT
    p.provider_code AS pcode,
    CASE
        WHEN nvl(COUNT(DISTINCT a.appt_no),
                 0) = 0 THEN
            '-'
        ELSE
            to_char(nvl(COUNT(DISTINCT a.appt_no),
                        0))
    END             AS numberappts,
    CASE
        WHEN nvl(SUM(DISTINCT aps.apptserv_fee),
                 0) = 0 THEN
            '-'
        ELSE
            to_char(nvl(SUM(DISTINCT aps.apptserv_fee),
                        0))
    END             AS totalfees,
    CASE
        WHEN nvl(SUM(DISTINCT api.as_item_quantity),
                 0) = 0 THEN
            '-'
        ELSE
            to_char(nvl(SUM(DISTINCT api.as_item_quantity),
                        0))
    END             AS noitems
FROM
    mns.provider         p
    LEFT JOIN mns.appointment      a
    ON p.provider_code = a.provider_code
       AND a.appt_datetime >= TO_DATE('10-SEP-2023 09:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
       AND a.appt_datetime <= TO_DATE('14-SEP-2023 17:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
    LEFT JOIN mns.appt_serv        aps
    ON aps.appt_no = a.appt_no
       AND a.appt_datetime >= TO_DATE('10-SEP-2023 09:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
       AND a.appt_datetime <= TO_DATE('14-SEP-2023 17:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
    LEFT JOIN mns.apptservice_item api
    ON api.appt_no = a.appt_no
       AND a.appt_datetime >= TO_DATE('10-SEP-2023 09:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
       AND a.appt_datetime <= TO_DATE('14-SEP-2023 17:00:00', 'dd-MON-yyyy HH24:MI:SS'
       )
GROUP BY
    p.provider_code;