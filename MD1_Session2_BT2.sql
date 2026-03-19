create table university.Students(
    student_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    birth_date date,
    email varchar(100) not null unique
);
create table university.Courses(
course_id serial primary key,
    course_name varchar(50) not null,
    credits integer
);
create table university.Enrollments(
    enrollment_id serial primary key,
    student_id integer references university.Students(student_id),
    course_id integer references university.Courses(course_id),
    enroll_date date
);
