-- Full Dummy Data Cleanup Script
-- Using Hard Delete carefully, enforcing cascading where possible

BEGIN;

-- 1. Remove Dummy Submissions, Enrollments, Attendance
DELETE FROM "AssignmentSubmissions" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');
DELETE FROM "Attendances" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');
DELETE FROM "Results" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');
DELETE FROM "Enrollments" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');
DELETE FROM "Payments" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');
DELETE FROM "Invoices" WHERE "StudentId" IN (SELECT "Id" FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%');

-- 2. Remove Dummy Students 
DELETE FROM "Students" WHERE "EnrollmentNumber" LIKE '%TEST%' OR "EnrollmentNumber" LIKE '%DUMMY%';

-- 3. Remove Dummy Faculty 
DELETE FROM "Faculty" WHERE "EmployeeId" LIKE '%TEST%' OR "EmployeeId" LIKE '%DUMMY%';

-- 4. Remove Dummy Semesters
DELETE FROM "Semesters" WHERE "Name" ILIKE '%test%' OR "Name" ILIKE '%dummy%';

-- 5. Remove Dummy Batches
DELETE FROM "Batches" WHERE "Name" ILIKE '%test%' OR "Name" ILIKE '%dummy%';

-- 6. Remove Dummy Departments
DELETE FROM "Departments" WHERE "Code" ILIKE '%test%' OR "Code" ILIKE '%dummy%';

-- 7. Remove Dummy Users
DELETE FROM "Users" WHERE "Email" ILIKE '%test%' OR "Email" ILIKE '%dummy%' OR "Username" ILIKE '%test%';

COMMIT;
