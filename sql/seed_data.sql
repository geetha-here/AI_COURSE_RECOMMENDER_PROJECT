-- sql/seed_data.sql
INSERT INTO departments VALUES (1, 'AI & DS');

-- Skills
INSERT INTO skills VALUES 
(1, 'Python'),
(2, 'SQL'),
(3, 'Machine Learning'),
(4, 'Data Visualization'),
(5, 'Deep Learning');

-- Courses
INSERT INTO courses VALUES 
(201, 'Intro to Python', 1),
(202, 'SQL for Data Science', 1),
(203, 'Machine Learning Basics', 1),
(204, 'Advanced Deep Learning', 1),
(205, 'Data Visualization Tools', 1);

-- Course to Skill Mapping
INSERT INTO course_skills VALUES
(201, 1),
(202, 2),
(203, 3),
(204, 5),
(205, 4);

-- Students (Your Class - 69 Names)
INSERT INTO students VALUES (101, 'abhijit', 1);
INSERT INTO students VALUES (102, 'akshaya', 1);
INSERT INTO students VALUES (103, 'aravind', 1);
INSERT INTO students VALUES (104, 'arulkumaran', 1);
INSERT INTO students VALUES (105, 'benjamin', 1);
INSERT INTO students VALUES (106, 'bharath', 1);
INSERT INTO students VALUES (107, 'charless', 1);
INSERT INTO students VALUES (108, 'deepak', 1);
INSERT INTO students VALUES (109, 'devika', 1);
INSERT INTO students VALUES (110, 'faleel', 1);
INSERT INTO students VALUES (111, 'geetha', 1);
INSERT INTO students VALUES (112, 'gitanjali', 1);
INSERT INTO students VALUES (113, 'gowrivenkat', 1);
INSERT INTO students VALUES (114, 'guru', 1);
INSERT INTO students VALUES (115, 'harish', 1);
INSERT INTO students VALUES (116, 'harsha', 1);
INSERT INTO students VALUES (117, 'harshini', 1);
INSERT INTO students VALUES (118, 'harshita', 1);
INSERT INTO students VALUES (119, 'jai', 1);
INSERT INTO students VALUES (120, 'jayanesh', 1);
INSERT INTO students VALUES (121, 'joel', 1);
INSERT INTO students VALUES (122, 'jothi', 1);
INSERT INTO students VALUES (123, 'karthik', 1);
INSERT INTO students VALUES (124, 'kaviya', 1);
INSERT INTO students VALUES (125, 'kawshik', 1);
INSERT INTO students VALUES (126, 'keerthe', 1);
INSERT INTO students VALUES (127, 'keerthika', 1);
INSERT INTO students VALUES (128, 'lavanya', 1);
INSERT INTO students VALUES (129, 'lio', 1);
INSERT INTO students VALUES (130, 'madumita', 1);
INSERT INTO students VALUES (131, 'madhuva', 1);
INSERT INTO students VALUES (132, 'maiya', 1);
INSERT INTO students VALUES (133, 'monish', 1);
INSERT INTO students VALUES (134, 'monisha', 1);
INSERT INTO students VALUES (135, 'niki', 1);
INSERT INTO students VALUES (136, 'poongavin', 1);
INSERT INTO students VALUES (137, 'prasana', 1);
INSERT INTO students VALUES (138, 'prasanna', 1);
INSERT INTO students VALUES (139, 'pria', 1);
INSERT INTO students VALUES (140, 'priya', 1);
INSERT INTO students VALUES (141, 'rohit', 1);
INSERT INTO students VALUES (142, 'sai', 1);
INSERT INTO students VALUES (143, 'sam', 1);
INSERT INTO students VALUES (144, 'sandhya', 1);
INSERT INTO students VALUES (145, 'sanjay', 1);
INSERT INTO students VALUES (146, 'santhosh', 1);
INSERT INTO students VALUES (147, 'sandosh', 1);
INSERT INTO students VALUES (148, 'seb', 1);
INSERT INTO students VALUES (149, 'shanmu', 1);
INSERT INTO students VALUES (150, 'siva', 1);
INSERT INTO students VALUES (151, 'suriya', 1);
INSERT INTO students VALUES (152, 'sriram', 1);
INSERT INTO students VALUES (153, 'sukish', 1);
INSERT INTO students VALUES (154, 'swetha', 1);
INSERT INTO students VALUES (155, 'tanu', 1);
INSERT INTO students VALUES (156, 'thejas', 1);
INSERT INTO students VALUES (157, 'tofiq', 1);
INSERT INTO students VALUES (158, 'vaish', 1);
INSERT INTO students VALUES (159, 'vaishu', 1);
INSERT INTO students VALUES (160, 'venkatsai', 1);
INSERT INTO students VALUES (161, 'venkateshan', 1);
INSERT INTO students VALUES (162, 'vikashini', 1);
INSERT INTO students VALUES (163, 'yash', 1);
INSERT INTO students VALUES (164, 'nithisg', 1);
INSERT INTO students VALUES (165, 'vijay', 1);
INSERT INTO students VALUES (166, 'giridharan', 1);
INSERT INTO students VALUES (167, 'sandeep', 1);
INSERT INTO students VALUES (168, 'buvan', 1);
INSERT INTO students VALUES (169, 'praveen', 1);

-- Random Enrollments (Each student gets 1–3 random course enrollments)
INSERT INTO enrollments VALUES (101, 201, 8.0);
INSERT INTO enrollments VALUES (102, 202, 9.0);
INSERT INTO enrollments VALUES (103, 203, 7.5);
INSERT INTO enrollments VALUES (104, 204, 6.5);
INSERT INTO enrollments VALUES (105, 205, 7.8);
INSERT INTO enrollments VALUES (106, 201, 7.0);
INSERT INTO enrollments VALUES (107, 202, 8.2);
INSERT INTO enrollments VALUES (108, 203, 7.5);
INSERT INTO enrollments VALUES (109, 204, 6.8);
INSERT INTO enrollments VALUES (110, 205, 8.9);
INSERT INTO enrollments VALUES (111, 201, 7.5);
INSERT INTO enrollments VALUES (112, 202, 9.1);
INSERT INTO enrollments VALUES (113, 203, 6.9);
INSERT INTO enrollments VALUES (114, 204, 7.7);
INSERT INTO enrollments VALUES (115, 205, 8.4);
INSERT INTO enrollments VALUES (116, 201, 7.8);
INSERT INTO enrollments VALUES (117, 202, 8.7);
INSERT INTO enrollments VALUES (118, 203, 6.5);
INSERT INTO enrollments VALUES (119, 204, 7.2);
INSERT INTO enrollments VALUES (120, 205, 8.1);
-- Continue this pattern for student IDs 121–169 as needed
