-- ============================================================
-- Student Management System - Sample Data
-- File 2 of 3: run after 01_schema.sql
-- ============================================================

INSERT INTO departments VALUES
(1, 'Electrical Engineering'),
(2, 'Computer Science'),
(3, 'Mechanical Engineering'),
(4, 'Electronics & Communication');

INSERT INTO instructors VALUES
(101, 'Dr. Anita Sen',      'anita.sen@college.edu',    1),
(102, 'Prof. Rajesh Kumar', 'rajesh.kumar@college.edu', 1),
(103, 'Dr. Meera Das',      'meera.das@college.edu',    2),
(104, 'Prof. Sanjay Ghosh', 'sanjay.ghosh@college.edu', 3),
(105, 'Dr. Priya Nair',     'priya.nair@college.edu',   4),
(106, 'Prof. Arjun Mehta',  'arjun.mehta@college.edu',  2);

INSERT INTO students VALUES
(1,  'Isha',    'Sharma',  'isha.sharma@college.edu',    'F', '2004-03-12', 1, 2023, 'Kolkata'),
(2,  'Rahul',   'Verma',   'rahul.verma@college.edu',    'M', '2003-11-05', 1, 2023, 'Howrah'),
(3,  'Ananya',  'Roy',     'ananya.roy@college.edu',     'F', '2004-07-21', 2, 2023, 'Kolkata'),
(4,  'Aman',    'Gupta',   'aman.gupta@college.edu',     'M', '2003-01-30', 2, 2023, 'Patna'),
(5,  'Sneha',   'Das',     'sneha.das@college.edu',      'F', '2004-09-14', 3, 2024, 'Durgapur'),
(6,  'Vikram',  'Singh',   'vikram.singh@college.edu',   'M', '2004-05-18', 3, 2024, 'Kolkata'),
(7,  'Priya',   'Mondal',  'priya.mondal@college.edu',   'F', '2005-02-02', 4, 2024, 'Siliguri'),
(8,  'Arjun',   'Bose',    'arjun.bose@college.edu',     'M', '2004-12-25', 4, 2024, 'Kolkata'),
(9,  'Kavya',   'Iyer',    'kavya.iyer@college.edu',     'F', '2004-06-08', 1, 2024, 'Howrah'),
(10, 'Rohan',   'Patel',   'rohan.patel@college.edu',    'M', '2003-08-19', 2, 2023, 'Ranchi'),
(11, 'Neha',    'Joshi',   'neha.joshi@college.edu',     'F', '2005-04-27', 4, 2025, 'Kolkata'),
(12, 'Sourav',  'Paul',    'sourav.paul@college.edu',    'M', '2005-10-11', 1, 2025, 'Durgapur'),
(13, 'Mohit',   'Dey',     'mohit.dey@college.edu',      'M', '2005-06-30', 3, 2025, 'Kolkata');

INSERT INTO courses VALUES
(201, 'Circuit Theory',            4, 1, 101),
(202, 'Power Systems',             4, 1, 102),
(203, 'Database Management',       3, 2, 103),
(204, 'Data Structures',           4, 2, 106),
(205, 'Thermodynamics',            3, 3, 104),
(206, 'Digital Electronics',       3, 4, 105),
(207, 'Control Systems',           4, 1, 101),
(208, 'Machine Design',            3, 3, 104),
(209, 'Renewable Energy Systems', 3, 1, 102);

INSERT INTO enrollments VALUES
(1,  1, 201, 'Sem 5', 92),
(2,  1, 202, 'Sem 5', 88),
(3,  1, 207, 'Sem 5', 90),
(4,  2, 201, 'Sem 5', 74),
(5,  2, 202, 'Sem 5', 68),
(6,  2, 207, 'Sem 5', 55),
(7,  3, 203, 'Sem 5', 95),
(8,  3, 204, 'Sem 5', 91),
(9,  4, 203, 'Sem 5', 62),
(10, 4, 204, 'Sem 5', 48),
(11, 5, 205, 'Sem 3', 81),
(12, 5, 208, 'Sem 3', 77),
(13, 6, 205, 'Sem 3', 38),
(14, 6, 208, 'Sem 3', 59),
(15, 7, 206, 'Sem 3', 85),
(16, 8, 206, 'Sem 3', 72),
(17, 9, 201, 'Sem 3', 79),
(18, 9, 202, 'Sem 3', 83),
(19, 10, 203, 'Sem 5', 70),
(20, 10, 204, 'Sem 5', 66),
(21, 11, 206, 'Sem 1', NULL),
(22, 12, 201, 'Sem 1', NULL);
