CREATE TABLE campers (
    camper_id   INT          NOT NULL,
    name        VARCHAR(50)  NOT NULL,
    program_id  INT          NULL,
    buddy_id    INT          NULL,
    PRIMARY KEY (camper_id),
    CONSTRAINT fk_campers_buddy
        FOREIGN KEY (buddy_id) REFERENCES campers(camper_id)
);

INSERT INTO campers (camper_id, name, program_id, buddy_id) VALUES
    (1, 'Jimmy',  4,    NULL),
    (2, 'Geri',   3,    NULL),
    (3, 'Nola',   1,    NULL),
    (4, 'Sasha',  3,    NULL),
    (5, 'Elyse',  NULL, NULL);

UPDATE campers SET buddy_id = 4 WHERE camper_id = 1; -- Jimmy  -> Sasha
UPDATE campers SET buddy_id = 5 WHERE camper_id = 3; -- Nola   -> Elyse
UPDATE campers SET buddy_id = 1 WHERE camper_id = 4; -- Sasha  -> Jimmy
UPDATE campers SET buddy_id = 3 WHERE camper_id = 5; -- Elyse  -> Nola
-- Geri (camper_id 2) stays NULL
