--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T3-mns-json.sql

--Student ID: 34168311
--Student Name: Ankit Maheskumar 
--Unit Code: FIT9132
--Applied Class No: 6

/* Comments for your marker:




*/

/*3(a)*/
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT TO GENERATE 
-- THE COLLECTION OF JSON DOCUMENTS HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SET PAGESIZE 200

SELECT
        JSON_OBJECT(
            '_id' VALUE appt_no,
                    'datetime' VALUE appt_datetime,
                    'provider_code' VALUE provider_code,
                    'provider_name' VALUE provider_title
                                          || '.'
                                          || ' '
                                          || provider_fname
                                          || ' '
                                          || provider_lname,
                    'item_totalcost' VALUE sum( distinct apptserv_itemcost),
                    'no_of_items' VALUE COUNT( item_id),
                    'items' VALUE JSON_ARRAYAGG(
                JSON_OBJECT(
                    'id' VALUE item_id,
                    'desc' VALUE item_desc,
                    'standardcost' VALUE item_stdcost,
                    'quantity' VALUE as_item_quantity
                )
            )
        FORMAT JSON)
        || ','
FROM
         mns.appointment 
     natural JOIN mns.provider 
     natural JOIN mns.appt_serv 
     natural JOIN mns.apptservice_item 
     natural JOIN mns.item 
GROUP BY
    appt_no,
    appt_datetime,
    provider_code,
    provider_title,
    provider_fname,
    provider_lname
ORDER BY
    appt_no;