create table elearning.Students(
    student_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique
);
create table elearning.Instructors(
    instructor_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique
);
create table elearning.Courses(
    course_id serial primary key,
    course_name varchar(100) not null,
    instructor_id int not null references elearning.Instructors(instructor_id)
);
create table elearning.Enrollments(
    enrollment_id serial primary key,
    student_id int references elearning.Students(student_id) on delete cascade,
    course_id int references elearning.Courses(course_id) on delete cascade,
    enrollment_date date not null
);
create table elearning.Assignments(
    assignment_id serial primary key,
    course_id int references elearning.Courses(course_id) on delete cascade,
    title varchar(100) not null,
    due_date date not null,
    description text not null
);
create table elearning.Submissions(
    submission_id serial primary key,
    assignment_id int references elearning.Assignments(assignment_id) on delete cascade,
    student_id int references elearning.Students(student_id) on delete cascade,
    submission_date date not null,
    grade int,
    comments text
);