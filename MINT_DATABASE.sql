create schema proj_cre;

Create Table Recruiter (
RecruiterID Numeric(15) Not Null, 
FirstName Varchar(20) Not Null,
LastName Varchar(20),
CompanyEmail Varchar(100),
CompanyAddress Varchar(100),
Industry Varchar(20),
PhoneNumber Varchar(15) Not Null,
Location Varchar(30),
Constraint R_PK Primary Key (RecruiterID)   #RecruiterID as the primary key 
);

insert into Recruiter values (372827299910374, 'John', 'Smith', 'jsmith.applecareers.com', '1 Apple Park Way', 'Tech', '877-360-5390', 'Towson, MD');
insert into Recruiter values (372910093645278, 'Mary', 'Brown', 'mbrown.johnshopkins.edu', '3400 N Charles St.', 'Medicine', '410-516-8000', 'Baltimore, MD');
insert into Recruiter values (869493085573849, 'Mason', 'Reinor', 'mreinor.bankofamerica.com', '100 N Tyron St.', 'Business', '800-432-1000', 'Baltimore, MD');
insert into Recruiter values (483982394000477, 'Raven', 'Jones', 'rjones.schwab.com', '3000 Schwab Way', 'Business', '800-435-4000', 'Belair, MD');
insert into Recruiter values (948362849994725, 'Alaya', 'Jackson', 'ajackson.betterhelp.com', '3155 Olsen Dr.', 'Psychology', '888-688-9296', 'Perry Hall, MD');

select * from Recruiter;

Create Table Advisor (
FacultyID Numeric(15) Not Null,
FirstName Varchar(20) Not Null,
LastName Varchar(20),
FacultyEmail Varchar(100) Not Null,
OfficeLocation Varchar(20),
constraint A_PK Primary Key (FacultyID)  #defines FacultyID as primary key 
);

insert into Advisor values (249294248294759, 'Meredith', 'Applegate', 'mapple.mint.com', 'YR312');
insert into Advisor values (487030204890498, 'Blane', 'Fischer', 'bfischer.mint.com', 'LA222');
insert into Advisor values (300598933938394, 'Fatima', 'Arra', 'farra.mint.com', 'YR118');
insert into Advisor values (134570432389408, 'George', 'Brandi', 'gbrandi.mint.com', 'SC4422');
insert into Advisor values (789470330839749, 'Brian', 'Johnson', 'bjohnson.mint.com', 'ST0306');

select * from Advisor;

Create Table JobListing (
ListingCode Numeric(15) Not Null,
JobTitle Varchar(50) Not Null,
HourlyRate Numeric(10,2), #allows monetary values to 2 decimal places 
EmploymentType Varchar(20),
Location Varchar(30),
Deadline Date,
RecruiterID Numeric(15) Not Null,
Constraint JL_PK Primary Key(ListingCode),          #Listing code as primary key
Constraint JL_FK Foreign Key(RecruiterID) References Recruiter(RecruiterID),  #Recruiter ID as foreign key
Constraint Rate_CK Check (HourlyRate >= 0),           #ensures hourly rate cant be negativew 
Constraint Type_CK Check (EmploymentType In ('Contract', 'Internship', 'Part-time', 'Full-time'))  
);
#Resticts employment type to 4 categories 

insert into JobListing values (378456739929019, 'App Developer', 55.95, 'Full-time', 'Remote', '2026-12-01', 372827299910374); # Recruiter John at apple 
insert into JobListing values (348793803840878, 'Clinical Nurse', 30.50, 'Internship', 'Baltimore, MD', '2027-01-01', 372910093645278); # Recruiter Mary at Johns Hopkins 
insert into JobListing values (743594839043890, 'Bank Receptionist', 16.50, 'Part-time', 'Baltimore, MD', '2027-03-01', 869493085573849); # Recruiter Mason at Bank of America
insert into JobListing values (439802943848038, 'Broker', 49.00, 'Full-time', 'Belair, MD', '2026-11-28', 483982394000477); #Recruiter Raven at Schwab
insert into JobListing values (874974830883098, 'Therapist', 38.85, 'Contract', 'Remote', '2027-01-01', 948362849994725 ); #Recruiter Alayna at BetterHelp

select * from JobListing;

Create Table Student (
StudentID Numeric(15) Not null,
FirstName Varchar(20) Not null,
LastName Varchar(20), 
Major Varchar(30) Not Null,
GPA Numeric(3,2),  #allows GPA values such as 3,75 and 4.00
AcademicYear Numeric(4),
StudentEmail Varchar(100),
StudentAddress Varchar(100),
FacultyID Numeric(15) Not null,
Constraint S_PK Primary Key(StudentID),   #defines StudentID as primary key 
Constraint S_FK Foreign Key(FacultyID) References Advisor(FacultyID),  #establishes relationship between student and advisor 
Constraint GPA_CK Check (GPA between 0 and 4)   #Restricts GPA to a proposed 4.0 grading scale 
);

insert into Student values (978028421847234, 'Sara', 'Miles', 'Psychology', 4.00, 2, 'smiles@students.towson.edu', '1000 York Rd', 487030204890498); #Advisor is Blane Fischer
insert into Student values (873085080840993, 'Claudia', 'Dela Paz', 'Information Systems', 3.9, 4, 'cdelapaz@students.towson.edu', '123 Joppa Rd', 249294248294759); #Advisor is Merideth Applegate
insert into Student values (242340804098303, 'Parul', 'Sharma', 'Information Systems', 3.85, 4, 'psharma2@students.towson.edu', '200 Goucher Blvd', 300598933938394); #Advisor is Fatima Arra
insert into Student values (579430835855984, 'Angie', 'Gene', 'Biology', 2.98, 3, 'agene3@students.towson.edu', '285 University Dr', 134570432389408); #Advisor is George Brandi
insert into Student values (570348909294244, 'Markus', 'White', 'Accounting', 4.00, 1, 'mwhite2@students.towson.edu', '118 Pulaski Dr', 789470330839749); #Advisor is Brian Johnson

select * from Student;

Create Table Application (
ApplicationID Numeric (15) Not null,
DateApplied Date Not null,
ApplicationStatus Varchar(20) Not null,
Resume Varchar(255) Not null,
CoverLetter Varchar(255) Not null, 
StudentID Numeric(15) Not null, 
ListingCode Numeric(15) Not null,
Constraint AP_PK Primary Key (ApplicationID),   #defines applicationID as primary key
Constraint AP_FK1 Foreign Key (StudentID) References Student(StudentID),   #identifies student who submitted applicaiton
Constraint AP_FK2 Foreign Key (ListingCode) References JobListing(ListingCode),  #identifies job listing associated with application
Constraint AP_Status_CK Check (ApplicationStatus In                   #restricts application status to proposed valid values 
('Submitted', 'Under Review', 'Accepted', 'Rejected', 'Withdrawn'))    
);

insert into Application values (130482084204820, '2026-11-15', 'Rejected', 'myResume.pdf', 'myCoverLetter.pdf', 978028421847234, 874974830883098); #Sara Miles applying for Therapist
insert into Application values (294309840893480, '2026-10-01', 'Under Review', 'ClaudiadelapazResume.pdf', 'Claudiadleapaz.CoverLetter.pdf', 873085080840993, 378456739929019); #Claduia applying for App Developer
insert into Application values (242340804098303, '2026-11-25', 'Accepted', 'Resume.pdf', 'CL.pdf', 242340804098303, 743594839043890); #Parul Applying for Bank Receptionist
insert into Application values (483048437902394, '2026-09-10', 'Under Review', 'AngieGeneResume.dox', 'AngieGeneCL.dox', 579430835855984, 348793803840878); #Angie applying for Clinical nurse
insert into Application values (583082048843948, '2026-12-01', 'Withdrawn', 'MWresume.pdf', 'MWcoverletter.pdf', 570348909294244, 439802943848038); #Markus applying for broker

select * from Application;

Create Table Interview (
InterviewID numeric(15) Not null, 
InterviewDate Date,
InterviewTime Time,
InterviewFormat Varchar(20),
InterviewLocation Varchar(100),
Status Varchar(20), 
ApplicationID Numeric(15) Not null, 
Constraint I_PK Primary Key (InterviewID),   #interview ID as primary key 
Constraint I_FK Foreign Key (ApplicationID) References Application(ApplicationID),  #established relationship between interview and application
Constraint Format_CK Check (InterviewFormat IN  #restict interview formats to proposed valid values 
('In-Person', 'Virtual', 'Phone')),
Constraint I_Status_CK Check (Status IN
('Scheduled', 'Completed', 'Canceled', 'Rescheduled'))
);

insert into Interview values (830832498732740, '2026-11-25', '12:00', 'Virtual', NULL, 'Completed', 130482084204820); #Sara Miles interview, Null location because it was virtual
insert into Interview values (723029136973972, '2026-11-01', '09:00', 'In-person', 'Apple, Towson Location', 'Completed', 294309840893480); #Claudia Interview
insert into Interview values (497203840843233, '2026-11-25', '10:30', 'Phone', NULL, 'Completed', 242340804098303); #Parul interview
insert into Interview values (247808084083339, '2026-12-01', '08:45', 'In-person', 'Johns Hopkins Hospital', 'Scheduled',483048437902394 ); #Angie's scheduled interview
insert into Interview values (570038208330843, '2026-12-18', '13:35', 'In-person', 'Schwab, Belair Location', 'Canceled', 583082048843948);

select * from Interview;




#===============queries======================


#1. identify all the students with 4.0 gpa who applied for jobs where the hourly rate is above the average compensation

SELECT 
    s.FirstName,
    s.LastName,
    s.GPA,
    ROUND(AVG(jl.HourlyRate), 2) AS AVGHrlyRate
FROM Student s
JOIN Application a ON s.StudentID = a.StudentID
JOIN JobListing jl ON a.ListingCode = jl.ListingCode
WHERE s.GPA = 4.0
GROUP BY s.StudentID, s.FirstName, s.LastName, s.GPA;

#2. What is the average GPA and total number of job  applications submitted by students in each major?
select 
    s.major,
    COUNT(a.ApplicationID) as TotalApps,
    AVG(s.GPA) as AverageGPA
    from Student s
    JOIN Application a on s.StudentID = a.StudentID
    GROUP BY s.Major
    Order By AverageGPA DESC;

#3.Which employment types have an average hourly rate  greater than $30.00, and how many applications has each received?

SELECT 
    jl.EmploymentType,
    COUNT(a.ApplicationID) AS AppCount,
    ROUND(AVG(jl.HourlyRate), 2) AS AVGHrlyRate,
    MAX(jl.HourlyRate) AS MaxHrlyRate
FROM JobListing jl
JOIN Application a ON jl.ListingCode = a.ListingCode
GROUP BY jl.EmploymentType
HAVING AVG(jl.HourlyRate) > 30.00
ORDER BY AVGHrlyRate DESC;

#4. How many completed interviews have been conducted  for each interview format, and what is the average hourly rate of the jobs for with those interviews?
SELECT 
    i.InterviewFormat,
    COUNT(i.InterviewID) AS CompletedInterviews,
    ROUND(AVG(jl.HourlyRate), 2) AS AvgJobHourlyRate
FROM Interview i
JOIN Application a ON i.ApplicationID = a.ApplicationID
JOIN JobListing jl ON a.ListingCode = jl.ListingCode
WHERE i.Status = 'Completed'
GROUP BY i.InterviewFormat
ORDER BY CompletedInterviews DESC;


#5. Which advisors are mentoring students with active  applications ('Under Review' or 'Accepted'), and what is the  highest hourly rate among the jobs their advisees applied for?
SELECT
adv.FacultyID,
adv.FirstName,
adv.LastName,
MAX(jl.HourlyRate) AS HighestAdviseeJobRate,
COUNT(a.ApplicationID) AS ActiveApplications,
a.ApplicationStatus
FROM Advisor adv
JOIN Student s ON adv.FacultyID = s.FacultyID
JOIN Application a ON s.StudentID = a.StudentID
JOIN JobListing jl ON a.ListingCode = jl.ListingCode
WHERE a.ApplicationStatus IN ('Under Review', 'Accepted')
GROUP BY adv.FacultyID, adv.FirstName, adv.LastName, a.ApplicationStatus
ORDER BY HighestAdviseeJobRate DESC;

#6. For each job location, how many applications have been submitted, what is the average GPA of the applicants,  and what is the highest hourly rate offered?

SELECT 
    jl.Location,
    COUNT(a.ApplicationID) AS TotalApplications,
    ROUND(AVG(s.GPA), 2) AS AverageApplicantGPA,
    MAX(jl.HourlyRate) AS MaxHourlyRate
FROM JobListing jl
JOIN Application a ON jl.ListingCode = a.ListingCode
JOIN Student s ON a.StudentID = s.StudentID
GROUP BY jl.Location
ORDER BY TotalApplications DESC, AverageApplicantGPA DESC;

#7. Identify all students who's application are under review. Include their full name, application status and the application ID.
select distinct s.firstname, s.lastname, a.applicationID, a.applicationStatus
from student s
join Application a ON s.StudentID = a.StudentID
where a.applicationStatus = 'Under Review';


#8. For each job listing, which jobs are full-time positions and pay more than $35.00 an hour? Displau the job title, type and hourly rate.

select j.jobTitle, j.employmentType, j.hourlyRate
from jobListing j
where j.listingCode in
(select j.listingCode 
from jobListing j
where j.employmentType = 'Full-time' AND j.hourlyRate > 35.00);

#9. What advisors are in the math building? Display their faculty ID, full name, office number and number students they advise. 

select a.facultyID, a.firstname, a.lastname, a.officeLocation, count(studentID) as totalStudents
from advisor a
left join student s on a.facultyID = s.facultyID
where a.officeLocation LIKE 'YR%'
group by a.facultyID, a.firstName, a.lastName, a.officeLocation;


#10. Find a job with the earliest deadline. Display the job title and deadline date.

select j.jobTitle, j.deadline
from jobListing j
where j.deadline =
(select MIN(j.deadline)
from jobListing j);

#11.Display all Recruiter's who's industry is Business and their job listing is part-time.

select r.recruiterID, r.firstName, r.lastName, r.industry, j.employmentType
from recruiter r
join jobListing j ON r.recruiterID = j.recruiterID
where r.industry = 'Business' and j.employmentType = 'Part-time';



#12. Which Job listings have received more than two applications and how many applications has each listing received?

Select J.ListingCOde, J.JobTitle,                  #displays job listing code and job title
Count(A.ApplicationID) AS TotalApplications       #Count applications recieved by each job listing and assigns results in alias
From Joblisting J                                 #retireves information from joblisting and assigns it to the alias J
Inner Join Application A                           #combines joblisting with matching records from application
On J.ListingCode = A.ListingCode                  #Matches primary key in job listing with foreign key in application
Group By J.ListingCode, J.JobTitle               #groups application records according to each individual job listing
Having Count(A.ApplicationID)>2                  #displays only job listing that received more than two applications
Order By TotalApplications Desc;               #sort the results from highest to the lowest number of applications

#real world purpose recruiters and advisors can identify which job opportunities generate the most interest among students


 #13 Which students have received more than one interview, and how many interviews has each student received

Select S.StudentID, S.FirstName, S.LastName,    #displays student ID, first name, and last name
Count(I.InterviewID) AS TotalInterviews        #counts the interview records associated with each student
From Student S                                 #Retrieves information from student and assigns it the alias S
Inner Join Application A                      #Combines student information with their applications
On S.StudentID = A.StudentID                  #matches each student with their submitted applications
Inner Join Interview I                      #combines application information with interview records
On A.ApplicationID= I.ApplicationID          #matches each application with its associated interviews
Group By S.StudentID, S.FirstName, S.LastName      #groups interview records according to each student
Having Count(I.InterviewID) > 1                       #includes only students who have received more than one interview
Order By TotalInterviews Desc;                        #sort students from the highest to the lowest number of interviews

#real world purpose academic advisors can monitor student progress and identify students who may benefit from interview preparation

#14 Help management team understand the relationship between application statuses and hourly compensation of positions students apply for

Select A.ApplicationStatus,                     #Displays the status of each application
Count(A.ApplicationID) As TotalApplications,     #counts the number of applications for each status
Avg(J.HourlyRate) As AverageHourlyRate          #calculates the average hourly rate of job listings associated with each application
From application A                              #retrieves records from application table
Inner Join Joblisting J                         #combines application and job listing table
On A.ListingCode = J.ListingCode                #matches applications with their corresponding job listings
Group By A.ApplicationStatus                     #groups applications according to their status
Order By TotalApplications Desc;                 #sorts the results from the highest to lowest application count


#Helps administrators and career advisors analyze application outcomes in relation to hourly compensation


#15 Determine how many applications are currently under review for students assigned to each advisor

Select AD.FacultyID, AD.FirstName, AD.LastName,       #which attribute will display the output AD is the alias for advisor table
Count(A.ApplicationID) As PendingApplications        #assigns a column alias and counts application records
From Advisor AD                                     #specifies advisor table
Inner Join Student S                                 #combines advisor table with student table
On AD.FacultyID = S.FacultyID                        #Connects primary key advisor table to foreign key in the student table
Inner Join Application A                             #joins previously combined records with the application table
On S.StudentID = A.StudentID                          #Joining student and application tables
Where A.ApplicationStatus = 'Under Review'              #only includes applications with the status under review
Group By AD.FacultyID, AD.FirstName, AD.LastName        #group remaining records by individual advisor
Order By PendingApplications Desc;                      #sort results based on calculated number of pending applications

#allows advisors whose students have applications currently under review. Helps manage workload 

#16 Which Job listings have not received any applications from students

Select J.ListingCode, J.JobTitle,           #displays job listing code and job title
Count(ApplicationID) As TotalApplications    #counts the number of applications associated with each job listing
From JobListing J                            #retrieves information from job listing and assigns alias J
Left Join Application A                      #inlcudes job listing, even listing without applications
On J.ListingCode = A.ListingCode             #matches job listing with their corresponding applications
Group by J.ListingCode, J.JobTitle            #groups records according to each job listing
Having Count(A.ApplicationID) = 0;             #displays only job listings that have received zero applications


#recruiters can identify job opportunities that are not attracting students

#=============creating the views:================

# View 1: Query 2
CREATE VIEW Major_Application_Summary AS
SELECT 
    s.Major,
    COUNT(a.ApplicationID) AS TotalApplications,
    ROUND(AVG(s.GPA), 2) AS AverageGPA
FROM Student s
JOIN Application a ON s.StudentID = a.StudentID
GROUP BY s.Major;

# View 2: Query 4
CREATE VIEW Completed_Interview_Stats AS
SELECT 
    i.InterviewFormat,
    COUNT(i.InterviewID) AS CompletedInterviews,
    ROUND(AVG(jl.HourlyRate), 2) AS AvgJobHourlyRate
FROM Interview i
JOIN Application a ON i.ApplicationID = a.ApplicationID
JOIN JobListing jl ON a.ListingCode = jl.ListingCode
WHERE i.Status = 'Completed'
GROUP BY i.InterviewFormat;

#view either view
SELECT * FROM Major_Application_Summary;
SELECT * FROM Completed_Interview_Stats;
