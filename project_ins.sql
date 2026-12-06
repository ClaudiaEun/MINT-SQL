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
Constraint JL_PK Primary Key(ListingCode),          #Listing code as primary key 
Constraint Rate_CK Check (HourlyRate >= 0),           #ensures hourly rate cant be negativew 
Constraint Type_CK Check (EmploymentType In ('Contract', 'Internship', 'Part-time', 'Full-time'))  
);
#Resticts employment type to 4 categories 

insert into JobListing values (378456739929019, 'App Developer', 55.95, 'Full-time', 'Remote', '2026-12-01');
insert into JobListing values (348793803840878, 'Clinical Nurse', 30.50, 'Internship', 'Baltimore, MD', '2027-01-01');
insert into JobListing values (743594839043890, 'Bank Receptionist', 16.50, 'Part-time', 'Baltimore, MD', '2027-03-01');
insert into JobListing values (439802943848038, 'Broker', 49.00, 'Full-time', 'Belair, MD', '2026-11-29');
insert into JobListing values (874974830883098, 'Therapist', 38.85, 'Contract', 'Remote', '2027-01-01');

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
insert into Interview values (570038208330843, '2026-12-18', '3:35', 'In-person', 'Schwab, Belair Location', 'Canceled', 583082048843948);

select * from Interview;
