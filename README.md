# School Billing System API

A Node.js + Express + MySQL backend API for managing a school billing system.

## Features

- Student management
- Bill creation and details
- Bill issuing to students, classes, or class groups
- Payment processing
- Scores management
- Subject and teacher management

## Setup

1. Clone the repository.
2. Install dependencies: `npm install`
3. Create a MySQL database named `school_billing`.
4. Update `.env` with your database credentials.
5. Run the SQL scripts below to create tables.
6. Start the server: `npm start` or `npm run dev`

## Environment Variables

Create a `.env` file with:

```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=password
DB_NAME=school_billing
DB_PORT=3306
PORT=3000
```

## Database Schema

Run these SQL commands to create the tables:

```sql
CREATE TABLE student (
  st_id VARCHAR(36) PRIMARY KEY,
  regnumber VARCHAR(50),
  fullname VARCHAR(100),
  dob DATE,
  gender VARCHAR(10),
  group_id VARCHAR(36),
  classid VARCHAR(36),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Bill (
  bill_id VARCHAR(36) PRIMARY KEY,
  bill_title VARCHAR(100)
);

CREATE TABLE Bill_detail (
  bill_detail_id VARCHAR(36) PRIMARY KEY,
  bill_id VARCHAR(36),
  description TEXT,
  Amount DECIMAL(10,2),
  FOREIGN KEY (bill_id) REFERENCES Bill(bill_id)
);

CREATE TABLE studentsissuedBills (
  st_assid_id VARCHAR(36) PRIMARY KEY,
  bill_id VARCHAR(36),
  stu_id VARCHAR(36),
  classid VARCHAR(36),
  termid VARCHAR(36),
  group_id VARCHAR(36),
  AcademicYearid VARCHAR(36),
  FOREIGN KEY (bill_id) REFERENCES Bill(bill_id),
  FOREIGN KEY (stu_id) REFERENCES student(st_id)
);

CREATE TABLE Payment (
  payment_id VARCHAR(36) PRIMARY KEY,
  Amount DECIMAL(10,2),
  receiptNo VARCHAR(50),
  modeofPayment VARCHAR(50),
  Paidby VARCHAR(100),
  Date DATE,
  termid VARCHAR(36),
  stu_id VARCHAR(36),
  class_id VARCHAR(36),
  academicyear_id VARCHAR(36),
  group_id VARCHAR(36),
  FOREIGN KEY (stu_id) REFERENCES student(st_id)
);

CREATE TABLE scores (
  scoreid VARCHAR(36) PRIMARY KEY,
  date DATE,
  classscore DECIMAL(5,2),
  examscore DECIMAL(5,2),
  totalscores DECIMAL(5,2),
  grade VARCHAR(10),
  subject_id VARCHAR(36),
  student_id VARCHAR(36),
  academic_id VARCHAR(36),
  class_id VARCHAR(36),
  termid VARCHAR(36),
  grade_id VARCHAR(36),
  FOREIGN KEY (student_id) REFERENCES student(st_id)
);

CREATE TABLE subject (
  subject_id VARCHAR(36) PRIMARY KEY,
  subject_name VARCHAR(100)
);

CREATE TABLE teacher (
  teacher_id VARCHAR(36) PRIMARY KEY,
  teacher_name VARCHAR(100)
);

CREATE TABLE subject_teachers (
  assign_id VARCHAR(36) PRIMARY KEY,
  subject_id VARCHAR(36),
  teacher_id VARCHAR(36),
  FOREIGN KEY (subject_id) REFERENCES subject(subject_id),
  FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);
```

## API Endpoints

### Students
- POST /v1/student/add
- GET /v1/student/all
- GET /v1/student/:id

### Bills
- POST /v1/bill/create
- POST /v1/bill/add-details
- GET /v1/bill/:bill_id/details

### Bill Issuing
- POST /v1/bill/issue/student
- POST /v1/bill/issue/class
- POST /v1/bill/issue/class-group

### Payments
- POST /v1/payment/add
- GET /v1/payment/student/:stu_id
- GET /v1/payment/receipt/:receiptNo

### Scores
- POST /v1/scores/add

### Subjects
- POST /v1/subject/add
- POST /v1/subject/assign-teacher

### Teachers
- POST /v1/teacher/add

## Technologies Used

- Node.js
- Express.js
- MySQL
- mysql2/promise
- UUID
- dotenv
