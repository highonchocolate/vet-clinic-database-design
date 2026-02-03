--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T2-mns-insert.sql

--Student ID: 34168311
--Student Name: Ankit Maheskumar
--Unit Code:FIT9132
--Applied Class No:5

/* Comments for your marker:




*/


--------------------------------------
--INSERT INTO emergency_contact
--------------------------------------
INSERT INTO emergency_contact VALUES (
    01,
    'Jack',
    'Black',
    '0471234568'
);

INSERT INTO emergency_contact VALUES (
    02,
    'Mark',
    'Rober',
    '0471237890'
);

INSERT INTO emergency_contact VALUES (
    03,
    'Remus',
    'Lupin',
    '0474537810'
);

INSERT INTO emergency_contact VALUES (
    04,
    'Fred',
    'Weasley',
    '0445678934'
);

INSERT INTO emergency_contact VALUES (
    05,
    'Kingsley',
    'Shacklebolt',
    '0474537896'
);


--------------------------------------
--INSERT INTO patient
--------------------------------------
INSERT INTO patient VALUES (
    10,
    'Chicken',
    'Tandoori',
    'Oakleigh',
    'Melbourne',
    'VIC',
    '3000',
    '14/Dec/1999',
    '0473031102',
    'chickentandoor@gmail.com',
    01
);

INSERT INTO patient VALUES (
    11,
    'Beef',
    'Curry',
    'Richmond',
    'Melbourne',
    'VIC',
    '3121',
    '22/Jan/1985',
    '0473031111',
    'beef.curry@gmail.com',
    02
);

INSERT INTO patient VALUES (
    12,
    'Pork',
    'Stir Fry',
    'Southbank',
    'Melbourne',
    'VIC',
    '3006',
    '07/Mar/1990',
    '0473031112',
    'pork.stirfry@gmail.com',
    02
);

INSERT INTO patient VALUES (
    13,
    'Lamb',
    'Roast',
    'Parramatta',
    'Sydney',
    'NSW',
    '2150',
    '15/Jul/1980',
    '0473031113',
    'lamb.roast@gmail.com',
    02
);

INSERT INTO patient VALUES (
    14,
    'Salmon',
    'Sushi',
    'Brisbane City',
    'Brisbane',
    'QLD',
    '4000',
    '03/Oct/1976',
    '0473031114',
    'salmon.sushi@gmail.com',
    05
);

INSERT INTO patient VALUES (
    15,
    'Tofu',
    'Stir Fry',
    'King Street',
    'Adelaide',
    'SA',
    '5000',
    '18/Feb/2006',
    '0473031115',
    'tofu.stirfry@gmail.com',
    05
);

INSERT INTO patient VALUES (
    16,
    'Shrimp',
    'Scampi',
    'Queen Street',
    'Perth',
    'WA',
    '6000',
    '29/Nov/2007',
    '0473031116',
    'shrimp.scampi@gmail.com',
    05
);

INSERT INTO patient VALUES (
    17,
    'Vegetable',
    'Curry',
    'Hobart',
    'Laxmi Road',
    'TAS',
    '7000',
    '12/May/2006',
    '0473031117',
    'vegetable.curry@gmail.com',
    03
);

INSERT INTO patient VALUES (
    18,
    'Duck',
    'Peking',
    'Ashley',
    'Darwin',
    'NT',
    '0800',
    '09/Apr/2009',
    '0473031118',
    'duck.peking@gmail.com',
    04
);

INSERT INTO patient VALUES (
    19,
    'Sausage',
    'Bangers',
    'FC Road',
    'Canberra',
    'ACT',
    '2600',
    '27/Dec/2008',
    '0473031119',
    'sausage.bangers@gmail.com',
    04
);


--------------------------------------
--INSERT INTO appointment
--------------------------------------
INSERT INTO appointment VALUES (
    01,
    TO_DATE('01/MAY/2023 09:00', 'DD/MON/YYYY HH24:MI'),
    02,
    'S',
    10,
    'GEN001',
    1,
    NULL
);

INSERT INTO appointment VALUES (
    02,
    TO_DATE('01/MAY/2023 09:00', 'DD/MON/YYYY HH24:MI'),
    03,
    'S',
    11,
    'GEN002',
    2,
    NULL
);

INSERT INTO appointment VALUES (
    03,
    TO_DATE('02/MAY/2023 14:30', 'DD/MON/YYYY HH24:MI'),
    04,
    'T',
    12,
    'GEN003',
    3,
    NULL
);

INSERT INTO appointment VALUES (
    04,
    TO_DATE('03/MAY/2023 10:00', 'DD/MON/YYYY HH24:MI'),
    05,
    'S',
    13,
    'ORS001',
    4,
    NULL
);

INSERT INTO appointment VALUES (
    05,
    TO_DATE('03/MAY/2023 10:00', 'DD/MON/YYYY HH24:MI'),
    06,
    'T',
    14,
    'PED001',
    5,
    NULL
);

INSERT INTO appointment VALUES (
    06,
    TO_DATE('01/MAY/2023 11:15', 'DD/MON/YYYY HH24:MI'),
    08,
    'L',
    15,
    'ORT001',
    6,
    NULL
);

INSERT INTO appointment VALUES (
    07,
    TO_DATE('01/MAY/2023 11:15', 'DD/MON/YYYY HH24:MI'),
    09,
    'S',
    16,
    'AST001',
    7,
    NULL
);

INSERT INTO appointment VALUES (
    08,
    TO_DATE('02/MAY/2023 16:45', 'DD/MON/YYYY HH24:MI'),
    11,
    'S',
    17,
    'PER001',
    8,
    NULL
);

INSERT INTO appointment VALUES (
    09,
    TO_DATE('02/MAY/2023 16:45', 'DD/MON/YYYY HH24:MI'),
    04,
    'S',
    12,
    'GEN003',
    3,
    03
);

INSERT INTO appointment VALUES (
    10,
    TO_DATE('03/MAY/2023 10:30', 'DD/MON/YYYY HH24:MI'),
    02,
    'S',
    19,
    'GEN001',
    10,
    NULL
);

INSERT INTO appointment VALUES (
    11,
    TO_DATE('03/MAY/2023 14:30', 'DD/MON/YYYY HH24:MI'),
    02,
    'T',
    10,
    'GEN001',
    01,
    01
);

INSERT INTO appointment VALUES (
    12,
    TO_DATE('02/MAY/2023 09:00', 'DD/MON/YYYY HH24:MI'),
    04,
    'S',
    11,
    'GEN003',
    12,
    NULL
);

INSERT INTO appointment VALUES (
    13,
    TO_DATE('02/MAY/2023 09:00', 'DD/MON/YYYY HH24:MI'),
    05,
    'S',
    13,
    'ORS001',
    04,
    04
);

INSERT INTO appointment VALUES (
    14,
    TO_DATE('03/MAY/2023 14:00', 'DD/MON/YYYY HH24:MI'),
    06,
    'T',
    13,
    'PED001',
    14,
    NULL
);

INSERT INTO appointment VALUES (
    15,
    TO_DATE('03/MAY/2023 14:00', 'DD/MON/YYYY HH24:MI'),
    08,
    'S',
    14,
    'ORT001',
    15,
    NULL
);

COMMIT;




















