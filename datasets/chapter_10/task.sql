-- =========================================================
-- HEAD FIRST CAMP — complete working dump
-- =========================================================

DROP TABLE IF EXISTS campers;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS programs;

-- =========================================================
-- 1. PROGRAMS (referenced by staff and campers)
-- =========================================================
CREATE TABLE programs (
    prog_id  INT          NOT NULL,
    program  VARCHAR(60)  NOT NULL,
    PRIMARY KEY (prog_id)
);

-- =========================================================
-- 2. JOBS (referenced by staff)
-- =========================================================
CREATE TABLE jobs (
    job_id  INT          NOT NULL,
    title   VARCHAR(60)  NOT NULL,
    PRIMARY KEY (job_id)
);

-- =========================================================
-- 3. STAFF
-- =========================================================
CREATE TABLE staff (
    staff_id    INT          NOT NULL,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    job_id      INT          NULL,
    manager_id  INT          NULL,          -- self-referencing FK
    email       VARCHAR(100) NULL,
    hire_date   DATE         NULL,
    program_id  INT          NULL,          -- intentionally NOT FK'd (orphan row exists)
    PRIMARY KEY (staff_id),
    CONSTRAINT fk_staff_job
        FOREIGN KEY (job_id)     REFERENCES jobs(job_id),
    CONSTRAINT fk_staff_manager
        FOREIGN KEY (manager_id) REFERENCES staff(staff_id)
    -- NOTE: no FK on program_id because row 7 intentionally has orphan 88
);

-- =========================================================
-- 4. CAMPERS
-- =========================================================
CREATE TABLE campers (
    camper_id       INT          NOT NULL,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) NULL,
    hometown_city   VARCHAR(60)  NULL,
    hometown_state  CHAR(2)      NULL,
    num_weeks       INT          NULL,
    program_id      INT          NULL,      -- intentionally NOT FK'd (orphan row exists)
    start_date      DATE         NULL,
    buddy_id        INT          NULL,
    PRIMARY KEY (camper_id),
    CONSTRAINT fk_campers_buddy
        FOREIGN KEY (buddy_id) REFERENCES campers(camper_id)
    -- NOTE: no FK on program_id because row 8 intentionally has orphan 99
);

-- =========================================================
-- DATA
-- =========================================================

-- ---------- PROGRAMS (4 rows) ----------
INSERT INTO programs (prog_id, program) VALUES
    (1, 'Wilderness Survival'),
    (2, 'Rock Climbing'),
    (3, 'Canoeing'),
    (4, 'Mountain Biking');

-- ---------- JOBS (4 rows) ----------
INSERT INTO jobs (job_id, title) VALUES
    (1, 'Camp Director'),
    (2, 'Program Lead'),
    (3, 'Counselor'),
    (4, 'Kitchen Staff');

-- ---------- STAFF (8 rows) ----------
-- Safe as one INSERT: every manager_id points to an already-inserted lower staff_id.
INSERT INTO staff (staff_id, first_name, last_name, job_id, manager_id, email, hire_date, program_id) VALUES
    (1, 'Sarah',   'Mitchell', 1, NULL, 'sarah.mitchell@camp.org',   '2018-03-12', NULL),  -- director, no program
    (2, 'Tom',     'Alvarez',  2, 1,    'tom.alvarez@camp.org',      '2020-05-01', 2),
    (3, 'Rachel',  'Green',    3, 2,    'RACHEL.GREEN@CAMP.ORG',     '2021-06-15', 1),     -- mixed-case email
    (4, 'Jamal',   'Wright',   3, 2,    'jamal.wright@camp.org',     '2021-06-15', 1),
    (5, 'Nina',    'Petrova',  2, 1,    'nina.petrova@camp.org',     '2019-04-22', 3),
    (6, 'Carlos',  'Mendez',   3, 5,    NULL,                        '2022-06-01', 3),     -- missing email
    (7, 'Emily',   'Zhao',     3, NULL, 'emily.zhao@camp,org',       '2023-05-30', 88),    -- orphan prog_id + bad email
    (8, 'David',   'Kim',      4, 1,    'david.kim@camp.org',        NULL,         NULL);   -- no hire date, no program

-- ---------- CAMPERS (10 rows) ----------
-- Step 1: insert every camper with buddy_id = NULL so the mutual
--         buddy pairs (1<->4 and 3<->5) don't trip fk_campers_buddy.
INSERT INTO campers (camper_id, first_name, last_name, email, hometown_city, hometown_state, num_weeks, program_id, start_date, buddy_id) VALUES
    (1,  'Jimmy',  'Patel',   'jimmy.patel@example.com',   'Austin',     'TX', 2,    4,    '2024-06-03', NULL),
    (2,  'Geri',   'Lopez',   NULL,                        'Denver',     'CO', 1,    3,    '2024-06-03', NULL),
    (3,  'Nola',   'Kim',     'nola.kim@example.com',      'Seattle',    'WA', 3,    1,    '2024-06-10', NULL),
    (4,  'Sasha',  'Ivanov',  'sasha.ivanov@example.com',  'Chicago',    'IL', 2,    3,    '2024-06-03', NULL),
    (5,  'Elyse',  'Brown',   'elyse.brown@example',       'Portland',   'OR', NULL, NULL, NULL,         NULL),  -- bad email, many NULLs
    (6,  'Marcus', 'Chen',    'MARCUS.CHEN@EXAMPLE.COM',   'San Jose',   'CA', 2,    2,    '2024-06-17', NULL),  -- mixed-case email
    (7,  'Priya',  'Nair',    'priya.nair@example.com',    'Austin',     'tx', 1,    4,    '2024-06-03', NULL),  -- lowercase state
    (8,  'Diego',  'Ramos',   NULL,                        'Phoenix',    'AZ', 2,    99,   '2024-06-10', NULL),  -- orphan program_id
    (9,  'Aiko',   'Tanaka',  'aiko.tanaka@example.com',   NULL,         'CA', 2,    1,    '2024-06-10', NULL),  -- missing city
    (10, 'Ben',    'O''Neil', 'ben.oneil@example.com',     'Boise',      'ID', 3,    2,    '2024-06-17', NULL);

-- Step 2: now that all camper_ids exist, set the buddy links.
UPDATE campers SET buddy_id = 4 WHERE camper_id = 1;  -- Jimmy -> Sasha
UPDATE campers SET buddy_id = 5 WHERE camper_id = 3;  -- Nola  -> Elyse
UPDATE campers SET buddy_id = 1 WHERE camper_id = 4;  -- Sasha -> Jimmy
UPDATE campers SET buddy_id = 3 WHERE camper_id = 5;  -- Elyse -> Nola
-- Geri (2) stays NULL
