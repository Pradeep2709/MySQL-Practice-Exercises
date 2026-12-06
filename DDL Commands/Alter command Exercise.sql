Drop database if exists DDL_Commands;
create DATABASE DDL_Commands;
use  DDL_Commands;

CREATE TABLE my_table(
id INT,
name VARCHAR(100) Not NULL,
age int NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO my_table (id, name, age) VALUES
(1, 'Rohit', 25),
(2, 'Sachin', 35),
(3, 'Vikas', 28);

-- Create my_table2
-- Create my_table2
CREATE TABLE my_table2(
    id INT,
    description VARCHAR(255) NOT NULL
);

-- Insert data into my_table2
INSERT INTO my_table2 (id, description) VALUES
(1, 'Item 1'),
(2, 'Item 2'),
(3, 'Item 3');

-- 1. Rename column name to full_name in my_table

ALTER TABLE my_table
RENAME COLUMN name TO full_name;
-- OR --
ALTER TABLE my_table
CHANGE COLUMN name full_name VARCHAR(100) NOT NULL;


-- 2. Change age in my_table from INT to BIGINT

ALTER TABLE my_table
MODIFY COLUMN age BIGINT NOT NULL;

-- 3. Add column email (VARCHAR(100)) to my_table

ALTER TABLE my_table
ADD COLUMN email VARCHAR(100);

-- 4. Add column middle_name (VARCHAR(50)) after name in my_table

ALTER TABLE my_table
ADD COLUMN middle_name VARCHAR(50) AFTER full_name;

-- ----------------------------------------------------
Describe my_table;
show create TABLE my_table;
Describe my_table2;
SHOW CREATE TABLE my_table2;

-- 5. Add column EMP_Rank (INT) as the first column in my_table

ALTER TABLE my_table
ADD COLUMN EMP_Rank INT FIRST;

-- 6. Change created_at in my_table from TIMESTAMP to DATETIME

ALTER TABLE my_table
MODIFY COLUMN created_at DATETIME DEFAULT CURRENT_TIMESTAMP;

-- 7. Change description in my_table2 from VARCHAR(255) to TEXT

ALTER TABLE my_table2
MODIFY COLUMN description TEXT NOT NULL;

-- 8. Make name in my_table nullable

ALTER TABLE my_table
MODIFY COLUMN full_name VARCHAR(100) NULL;

-- 9. Add a PRIMARY KEY constraint on id in my_table

ALTER TABLE my_table
MODIFY COLUMN id INT NOT NULL,
ADD PRIMARY KEY (id);

-- 10. Drop middle_name from my_table

ALTER TABLE my_table
DROP COLUMN middle_name;

-- 11. Rename email_address back to email in my_table

ALTER TABLE my_table
RENAME COLUMN email TO email_address;

-- 12. Change age in my_table to allow NULL values

ALTER TABLE my_table
MODIFY COLUMN age BIGINT NULL;

-- 13. Add a foreign key on my_table2.id referencing my_table.id

ALTER TABLE my_table2
ADD CONSTRAINT fk_id FOREIGN KEY (id) REFERENCES my_table(id);

-- 14. Remove a foreign key constraint from my_table2 referencing my_table

ALTER TABLE my_table2
DROP FOREIGN KEY fk_id;

-- 15. Change name in my_table to allow up to 200 characters

ALTER TABLE my_table
MODIFY COLUMN full_name VARCHAR(100);

-- -------------------------------------------------------
-- 16. Drop my_table2 from the database

DROP TABLE my_table2;

-- 17. Drop foreign key constraint fk_id in my_table2

ALTER TABLE my_table2
DROP FOREIGN KEY fk_id;

-- 18. Drop the PRIMARY KEY constraint on id in my_table

ALTER TABLE my_table
DROP PRIMARY KEY;

-- 19. Drop column age from my_table

ALTER TABLE my_table
DROP COLUMN age;

-- 20. Drop the DDL_Commands database

DROP DATABASE ddl_commands;
