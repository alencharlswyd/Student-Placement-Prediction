USE student_placement_db;

DELETE FROM students
WHERE student_id BETWEEN 11 AND 15;

SELECT* FROM students;

INSERT INTO student_skills
(student_id, aptitude_score,
communication_score, technical_score,
internships, projects, certifications)
VALUES
(1, 85, 80, 90, 2, 3, 2),
(2, 55, 60, 50, 0, 1, 0),
(3, 90, 88, 92, 3, 4, 3),
(4, 70, 72, 68, 1, 2, 1),
(5, 82, 85, 80, 2, 3, 2);

SELECT * FROM student_placement_db.student_skills;

USE student_placement_db;

CREATE TABLE IF NOT EXISTS placement_records (
    placement_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL UNIQUE,
    placement_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

INSERT INTO student_placement_db.placement_records
(student_id, placement_status)
VALUES
(1, 'Placed'),
(2, 'Not Placed'),
(3, 'Placed'),
(4, 'Not Placed'),
(5, 'Placed');

SELECT * FROM student_placement_db.placement_records;

SELECT placement_status,
       COUNT(*) AS total_students
FROM student_placement_db.placement_records
GROUP BY placement_status;

SELECT
    s.student_id,
    s.student_name,
    s.cgpa,
    sk.technical_score,
    sk.communication_score,
    sk.internships,
    p.placement_status
FROM student_placement_db.students s
JOIN student_placement_db.student_skills sk
ON s.student_id = sk.student_id
JOIN student_placement_db.placement_records p
ON s.student_id = p.student_id;