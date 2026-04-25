/*
  Name: Abduselam B. Mohammed
   Course: ICS311-Database Management Systems
   Professor: Velma, Anusha Reddy
   Date: April 8,2026
   Tittle: Project Step3-Building the database
   */
create database job_recommendation_system;
use job_recommendation_system;
create table APPLICANT (
    applicant_id int,
    first_name varchar(50),
    last_name varchar(50),
    education_level varchar(50),
    city varchar(50),
    state varchar(50),
    zip_code varchar(10),
    email varchar(100),
    experience int,
    contact_phone varchar(20),
    career_interest varchar(100),
    primary key (applicant_id)
);

create table EMPLOYER(
    employer_id int,
    company_name varchar(100),
    contact_name varchar(100),
    email varchar(100),
    phone varchar(20),
    industry varchar(50),
    city varchar(50),
    state varchar(50),
    primary key (employer_id)
    );

create table SKILL (
    skill_id int,
    skill_name varchar(100),
    skill_type varchar(50),
    primary key (skill_id)
);

create table JOB_POSTING (
    job_id int,
    employer_id int,
    job_title varchar(100),
    job_description varchar(255),
    job_category varchar(50),
    location_city varchar(50),
    location_state varchar(50),
    salary_range varchar(50),
    employment_type varchar(50),
    date_posted date,
    status varchar(30),
    primary key (job_id),
    foreign key (employer_id) references EMPLOYER(employer_id)
);

create table APPLICATION (
    application_id int,
    applicant_id int,
    job_id int,
    application_date date,
    application_status varchar(30),
    primary key (application_id),
    foreign key (applicant_id) references APPLICANT(applicant_id),
    foreign key (job_id) references JOB_POSTING(job_id)
);

create table APPLICANT_SKILL (
    applicant_id int,
    skill_id int,
    proficiency_level varchar(30),
    years_used int,
    primary key (applicant_id, skill_id),
    foreign key (applicant_id) references APPLICANT(applicant_id),
    foreign key (skill_id) references SKILL(skill_id)
);

create table JOB_REQUIREMENT (
    job_id int,
    skill_id int,
    required_level varchar(30),
    primary key (job_id, skill_id),
    foreign key (job_id) references JOB_POSTING(job_id),
    foreign key (skill_id) references SKILL(skill_id)
);

insert into APPLICANT values
(101, 'Abdi', 'Mohamed', 'Bachelors', 'Minneapolis', 'MN', '55404', 'abdi101@email.com', 2, '612-555-1001', 'Data Analyst'),
(102, 'Asha', 'Ali', 'Masters', 'Saint Paul', 'MN', '55106', 'asha102@email.com', 4, '651-555-1002', 'Software Developer'),
(103, 'Yusuf', 'Hassan', 'Bachelors', 'Rochester', 'MN', '55901', 'yusuf103@email.com', 3, '507-555-1003', 'Database Administrator'),
(104, 'Fatuma', 'Nur', 'Associate', 'Minneapolis', 'MN', '55411', 'fatuma104@email.com', 1, '612-555-1004', 'IT Support'),
(105, 'Hodan', 'Omar', 'Bachelors', 'Chicago', 'IL', '60616', 'hodan105@email.com', 5, '312-555-1005', 'Business Analyst');

insert into EMPLOYER values
(201, 'NorthTech Solutions', 'Karen Smith', 'karen@northtech.com', '612-555-2001', 'Technology', 'Minneapolis', 'MN'),
(202, 'DataBridge Analytics', 'James Lee', 'james@databridge.com', '651-555-2002', 'Analytics', 'Saint Paul', 'MN'),
(203, 'HealthSoft Systems', 'Maria Chen', 'maria@healthsoft.com', '507-555-2003', 'Healthcare IT', 'Rochester', 'MN'),
(204, 'Midwest Finance Group', 'Robert King', 'robert@midwestfinance.com', '312-555-2004', 'Finance', 'Chicago', 'IL'),
(205, 'CloudCore Services', 'Emily Davis', 'emily@cloudcore.com', '414-555-2005', 'Cloud Computing', 'Milwaukee', 'WI');

insert into SKILL values
(301, 'SQL', 'Technical'),
(302, 'Python', 'Technical'),
(303, 'Excel', 'Technical'),
(304, 'Java', 'Technical'),
(305, 'Communication', 'Soft Skill'),
(306, 'Data Analysis', 'Technical');

insert into JOB_POSTING values
(401, 201, 'Junior Data Analyst', 'Analyze reports and dashboards', 'Analytics', 'Minneapolis', 'MN', '$55,000-$65,000', 'Full-Time', '2026-04-01', 'Active'),
(402, 202, 'Business Analyst', 'Work with business data and reporting', 'Business', 'Saint Paul', 'MN', '$60,000-$72,000', 'Full-Time', '2026-04-02', 'Active'),
(403, 203, 'Database Assistant', 'Support database operations and queries', 'Database', 'Rochester', 'MN', '$50,000-$62,000', 'Full-Time', '2026-04-03', 'Active'),
(404, 204, 'SQL Developer', 'Build SQL queries and reports', 'Development', 'Chicago', 'IL', '$70,000-$85,000', 'Full-Time', '2026-04-04', 'Active'),
(405, 205, 'IT Support Specialist', 'Provide user support and troubleshooting', 'Support', 'Milwaukee', 'WI', '$45,000-$55,000', 'Full-Time', '2026-04-05', 'Closed'),
(406, 201, 'Python Reporting Intern', 'Prepare scripts and reporting tools', 'Analytics', 'Minneapolis', 'MN', '$20/hr', 'Internship', '2026-04-06', 'Active');

insert into APPLICATION values
(501, 101, 401, '2026-04-07', 'Submitted'),
(502, 102, 404, '2026-04-07', 'Interview'),
(503, 103, 403, '2026-04-08', 'Submitted'),
(504, 104, 405, '2026-04-08', 'Rejected'),
(505, 105, 402, '2026-04-09', 'Submitted'),
(506, 101, 406, '2026-04-10', 'Submitted');

insert into APPLICANT_SKILL values
(101, 301, 'Intermediate', 2),
(101, 303, 'Advanced', 4),
(101, 306, 'Intermediate', 2),
(102, 302, 'Advanced', 4),
(102, 304, 'Intermediate', 3),
(102, 305, 'Advanced', 5),
(103, 301, 'Advanced', 3),
(103, 306, 'Intermediate', 2),
(104, 305, 'Advanced', 2),
(104, 303, 'Intermediate', 1),
(105, 301, 'Advanced', 5),
(105, 302, 'Intermediate', 3),
(105, 303, 'Advanced', 5),
(105, 306, 'Advanced', 5);

insert into JOB_REQUIREMENT values
(401, 301, 'Intermediate'),
(401, 306, 'Intermediate'),
(401, 303, 'Intermediate'),
(402, 303, 'Advanced'),
(402, 305, 'Intermediate'),
(402, 306, 'Intermediate'),
(403, 301, 'Intermediate'),
(403, 305, 'Intermediate'),
(404, 301, 'Advanced'),
(404, 304, 'Intermediate'),
(405, 305, 'Advanced'),
(405, 303, 'Intermediate'),
(406, 302, 'Intermediate'),
(406, 303, 'Intermediate');

create view JOB_MATCH_V as
select A.applicant_id, A.first_name, A.last_name, J.job_id, J.job_title, count(*) as matching_skill_count
from APPLICANT A, APPLICANT_SKILL S1, JOB_REQUIREMENT R, JOB_POSTING J
where A.applicant_id = S1.applicant_id
and S1.skill_id = R.skill_id
and R.job_id = J.job_id
group by A.applicant_id, A.first_name, A.last_name, J.job_id, J.job_title;

select job_id, job_title, location_city, location_state
from JOB_POSTING
where location_city = 'Minneapolis'
order by job_title;

select A.applicant_id, A.first_name, A.last_name, P.application_status
from APPLICANT A, APPLICATION P
where A.applicant_id = P.applicant_id
and P.job_id = 401
order by A.last_name;

select E.company_name, count(*) as num_active_jobs
from EMPLOYER E, JOB_POSTING J
where E.employer_id = J.employer_id
and J.status = 'Active'
group by E.company_name
order by num_active_jobs desc;

select S.skill_name, count(*) as times_requested
from SKILL S, JOB_REQUIREMENT J
where S.skill_id = J.skill_id
group by S.skill_name
order by times_requested desc;

select A.applicant_id, A.first_name, A.last_name
from APPLICANT A left outer join APPLICATION P on (A.applicant_id = P.applicant_id)
where P.application_id is null;

select education_level, avg(experience) as avg_experience
from APPLICANT
group by education_level
order by avg_experience desc;

select J.job_id, J.job_title, count(*) as total_skills_required
from JOB_POSTING J, JOB_REQUIREMENT R
where J.job_id = R.job_id
group by J.job_id, J.job_title
having count(*) >= 3
order by total_skills_required desc;

select distinct A.applicant_id, A.first_name, A.last_name
from APPLICANT A, APPLICANT_SKILL S, JOB_REQUIREMENT R
where A.applicant_id = S.applicant_id
and S.skill_id = R.skill_id
and R.job_id = 401
order by A.last_name;

select first_name, last_name, job_title, matching_skill_count
from JOB_MATCH_V
where matching_skill_count >= 2
order by matching_skill_count desc, last_name;

select A.first_name, A.last_name, E.company_name, J.job_title
from APPLICANT A, EMPLOYER E, JOB_POSTING J
where A.state = E.state
and E.employer_id = J.employer_id
order by A.last_name, E.company_name;

select application_status, count(*) as total_applications
from APPLICATION
group by application_status
having count(*) >= 1
order by total_applications desc;

#Report1
select job_id, job_title, location_city, location_state
from JOB_POSTING
where location_city = 'Minneapolis'
order by job_title;

#Report2
select A.applicant_id, A.first_name, A.last_name, P.application_status
from APPLICANT A, APPLICATION P
where A.applicant_id = P.applicant_id
and P.job_id = 401
order by A.last_name;

#Report3
select E.company_name, count(*) as num_active_jobs
from EMPLOYER E, JOB_POSTING J
where E.employer_id = J.employer_id
and J.status = 'Active'
group by E.company_name
order by num_active_jobs desc;

#Report4
select S.skill_name, count(*) as times_requested
from SKILL S, JOB_REQUIREMENT J
where S.skill_id = J.skill_id
group by S.skill_name
order by times_requested desc;

#Report5
select A.applicant_id, A.first_name, A.last_name
from APPLICANT A left outer join APPLICATION P
on (A.applicant_id = P.applicant_id)
where P.application_id is null;

#Report6
select education_level, avg(experience) as avg_experience
from APPLICANT
group by education_level
order by avg_experience desc;