create table students(
	student_id serial PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	birth_date date,
	email varchar(50) NOT NULL UNIQUE
);

create table courses(
	course_id serial PRIMARY KEY,
	course_name varchar(100) NOT NULL,
	credits int 
);

create table enrollments(
    enrollment_id serial PRIMARY KEY,
	student_id int references students(student_id),
	course_id int references courses(course_id),
	enroll_date date
);