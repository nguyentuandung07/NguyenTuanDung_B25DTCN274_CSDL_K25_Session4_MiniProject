CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(255) NOT NULL,
    teacher_email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(255) NOT NULL,
    date_of_birth DATE NOT NULL,
    student_email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(255) NOT NULL,
    course_desc TEXT NOT NULL,
    total_session INT NOT NULL CHECK (total_session > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher (teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student (student_id),
    FOREIGN KEY (course_id) REFERENCES Course (course_id)
);

CREATE TABLE Score (
    student_id INT,
    course_id INT,
    MidtermScore DECIMAL(4, 2) CHECK (
        MidtermScore >= 0
        AND MidtermScore <= 10
    ),
    FinalScore DECIMAL(4, 2) CHECK (
        FinalScore >= 0
        AND FinalScore <= 10
    ),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) REFERENCES Enrollment (student_id, course_id)
);

-- Insert data
INSERT INTO
    Teacher (teacher_name, teacher_email)
VALUES (
        'John Doe',
        'john.doe@university.edu'
    ),
    (
        'Jane Smith',
        'jane.smith@university.edu'
    ),
    (
        'Bob Johnson',
        'bob.johnson@university.edu'
    ),
    (
        'Alice Brown',
        'alice.brown@university.edu'
    ),
    (
        'Charlie Wilson',
        'charlie.wilson@university.edu'
    );

INSERT INTO
    Student (
        student_name,
        date_of_birth,
        student_email
    )
VALUES (
        'Alice Smith',
        '2000-05-15',
        'alice.smith@student.university.edu'
    ),
    (
        'Bob Davis',
        '2001-03-22',
        'bob.davis@student.university.edu'
    ),
    (
        'Carol White',
        '2000-11-08',
        'carol.white@student.university.edu'
    ),
    (
        'David Lee',
        '2001-07-30',
        'david.lee@student.university.edu'
    ),
    (
        'Emma Taylor',
        '2000-09-12',
        'emma.taylor@student.university.edu'
    );

INSERT INTO
    Course (
        course_name,
        course_desc,
        total_session,
        teacher_id
    )
VALUES (
        'Introduction to Computer Science',
        'An introductory course on computer science concepts and programming.',
        30,
        1
    ),
    (
        'Web Development',
        'Learn HTML, CSS, and JavaScript.',
        25,
        2
    ),
    (
        'Database Design',
        'Master SQL and database concepts.',
        20,
        3
    ),
    (
        'Python Programming',
        'Advanced Python programming techniques.',
        28,
        4
    ),
    (
        'Data Structures',
        'Learn fundamental data structures.',
        32,
        5
    );

INSERT INTO
    Enrollment (student_id, course_id)
VALUES (1, 1),
    (1, 2),
    (2, 1),
    (2, 3),
    (3, 2),
    (3, 4),
    (4, 3),
    (4, 5),
    (5, 1),
    (5, 5);

INSERT INTO
    Score (
        student_id,
        course_id,
        MidtermScore,
        FinalScore
    )
VALUES (1, 1, 8.5, 9.0),
    (1, 2, 7.5, 8.5),
    (2, 1, 9.0, 9.5),
    (2, 3, 8.0, 8.8),
    (3, 2, 7.0, 7.8),
    (3, 4, 8.5, 9.2),
    (4, 3, 9.2, 9.5),
    (4, 5, 8.0, 8.5),
    (5, 1, 7.8, 8.2),
    (5, 5, 9.0, 9.3);

UPDATE Student
SET
    student_email = 'new.email@student.university.edu'
WHERE
    student_id = 1;

UPDATE Course
SET
    course_desc = 'An updated description for the Introduction to Computer Science course.'
WHERE
    course_id = 1;

UPDATE Score
SET
    FinalScore = 9.5
WHERE
    student_id = 1
    AND course_id = 1;

DELETE FROM Enrollment WHERE student_id = 2 AND course_id = 3;

SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Score;