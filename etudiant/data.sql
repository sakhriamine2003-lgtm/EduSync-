CREATE DATABASE school ;

USE school ;

CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    label VARCHAR(50) NOT NULL
);

CREATE TABLE classes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    salle VARCHAR(50)
);

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role_id INT,
    class_id INT,

    FOREIGN KEY (role_id) REFERENCES roles(id),
    FOREIGN KEY (class_id) REFERENCES classes(id)
);


CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    volume_hours INT,
    professor_id INT,

    FOREIGN KEY (professor_id) REFERENCES users(id)
);


CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    status VARCHAR(50) DEFAULT 'Actif',

    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO roles (label) VALUES
('Admin'),
('Professeur'),
('Etudiant');


INSERT INTO classes (nom, salle) VALUES
('2AP1', 'Salle 101'),
('2AP2', 'Salle 102'),
('1AP1', 'Salle 201');


INSERT INTO users (firstname, lastname, email, password, role_id, class_id) VALUES
('Ahmed', 'Ali', 'ahmed@gmail.com', '123456', 3, 1),
('Sara', 'Benali', 'sara@gmail.com', '123456', 3, 2),
('Youssef', 'Amrani', 'youssef@gmail.com', '123456', 2, NULL),
('Admin', 'System', 'admin@gmail.com', 'admin123', 1, NULL);


INSERT INTO courses (title, description, volume_hours, professor_id) VALUES
('SQL Basics', 'Introduction aux bases de données', 20, 3),
('PHP Avancé', 'Programmation backend avec PHP', 30, 3);


INSERT INTO enrollments (student_id, course_id, status) VALUES
(1, 1, 'Actif'),
(1, 2, 'Actif'),
(2, 1, 'Actif');
