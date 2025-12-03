
DROP TABLE IF EXISTS scores;
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS studentsissuedBills;
DROP TABLE IF EXISTS Bill_detail;
DROP TABLE IF EXISTS Bill;
DROP TABLE IF EXISTS class_subjects;
DROP TABLE IF EXISTS subject_teachers;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS term;
DROP TABLE IF EXISTS Academic;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS class;
DROP TABLE IF EXISTS grade;



CREATE TABLE grade (
  grade_id CHAR(36) PRIMARY KEY,
  grade VARCHAR(50) NOT NULL,
  INDEX idx_grade_id (grade_id)
) ENGINE=InnoDB;

CREATE TABLE class (
  classid INT PRIMARY KEY,
  classname VARCHAR(100) NOT NULL,
  INDEX idx_classid (classid)
) ENGINE=InnoDB;

CREATE TABLE subjects (
  sub_id CHAR(36) PRIMARY KEY,
  subject VARCHAR(255) NOT NULL,
  INDEX idx_sub_id (sub_id)
) ENGINE=InnoDB;

CREATE TABLE Teachers (
  teacherid CHAR(36) PRIMARY KEY,
  teacher_name VARCHAR(255) NOT NULL,
  INDEX idx_teacherid (teacherid)
) ENGINE=InnoDB;

CREATE TABLE Academic (
  year_id CHAR(36) PRIMARY KEY,
  aca_year VARCHAR(50) NOT NULL,
  INDEX idx_year_id (year_id)
) ENGINE=InnoDB;

CREATE TABLE term (
  termid CHAR(36) PRIMARY KEY,
  term VARCHAR(50) NOT NULL,
  academic_yearid CHAR(36) NOT NULL,
  FOREIGN KEY (academic_yearid) REFERENCES Academic(year_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_termid (termid),
  INDEX idx_academic_yearid (academic_yearid)
) ENGINE=InnoDB;

CREATE TABLE student (
  st_id CHAR(36) PRIMARY KEY,
  regnumber VARCHAR(100) UNIQUE NOT NULL,
  fullname VARCHAR(255) NOT NULL,
  dob DATE,
  gender VARCHAR(10),
  Status VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  group_id CHAR(36) NOT NULL,
  classid INT NOT NULL,
  FOREIGN KEY (group_id) REFERENCES grade(grade_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (classid) REFERENCES class(classid) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_st_id (st_id),
  INDEX idx_regnumber (regnumber),
  INDEX idx_group_id (group_id),
  INDEX idx_classid (classid)
) ENGINE=InnoDB;

CREATE TABLE subject_teachers (
  teacherid CHAR(36) NOT NULL,
  subject_id CHAR(36) NOT NULL,
  PRIMARY KEY (teacherid, subject_id),
  FOREIGN KEY (teacherid) REFERENCES Teachers(teacherid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (subject_id) REFERENCES subjects(sub_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_teacherid (teacherid),
  INDEX idx_subject_id (subject_id)
) ENGINE=InnoDB;

CREATE TABLE class_subjects (
  c_s_id CHAR(36) PRIMARY KEY,
  class_id INT NOT NULL,
  subject_id CHAR(36) NOT NULL,
  FOREIGN KEY (class_id) REFERENCES class(classid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (subject_id) REFERENCES subjects(sub_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_c_s_id (c_s_id),
  INDEX idx_class_id (class_id),
  INDEX idx_subject_id (subject_id)
) ENGINE=InnoDB;

CREATE TABLE Bill (
  bill_id CHAR(36) PRIMARY KEY,
  bill_title VARCHAR(255) NOT NULL,
  INDEX idx_bill_id (bill_id)
) ENGINE=InnoDB;

CREATE TABLE Bill_detail (
  bill_detail_id CHAR(36) PRIMARY KEY,
  bill_id CHAR(36) NOT NULL,
  description VARCHAR(255),
  Amount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (bill_id) REFERENCES Bill(bill_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_bill_detail_id (bill_detail_id),
  INDEX idx_bill_id (bill_id)
) ENGINE=InnoDB;

CREATE TABLE studentsissuedBills (
  st_assid_id CHAR(36) PRIMARY KEY,
  bill_id CHAR(36) NOT NULL,
  stu_id CHAR(36) NOT NULL,
  classid INT NOT NULL,
  term_id CHAR(36) NOT NULL,
  group_id CHAR(36) NOT NULL,
  AcademicYearid CHAR(36) NOT NULL,
  FOREIGN KEY (bill_id) REFERENCES Bill(bill_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (stu_id) REFERENCES student(st_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (classid) REFERENCES class(classid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (term_id) REFERENCES term(termid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (group_id) REFERENCES grade(grade_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (AcademicYearid) REFERENCES Academic(year_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_st_assid_id (st_assid_id),
  INDEX idx_bill_id (bill_id),
  INDEX idx_stu_id (stu_id),
  INDEX idx_classid (classid),
  INDEX idx_term_id (term_id),
  INDEX idx_group_id (group_id),
  INDEX idx_AcademicYearid (AcademicYearid)
) ENGINE=InnoDB;

CREATE TABLE Payment (
  payment_id CHAR(36) PRIMARY KEY,
  Amount DECIMAL(10,2) NOT NULL,
  receiptNo VARCHAR(100) NOT NULL,
  modeofPayment VARCHAR(50),
  Paidby VARCHAR(255),
  Date DATE,
  term_id CHAR(36) NOT NULL,
  stu_id CHAR(36) NOT NULL,
  class_id INT NOT NULL,
  academicyear_id CHAR(36) NOT NULL,
  group_id CHAR(36) NOT NULL,
  FOREIGN KEY (term_id) REFERENCES term(termid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (stu_id) REFERENCES student(st_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (class_id) REFERENCES class(classid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (academicyear_id) REFERENCES Academic(year_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (group_id) REFERENCES grade(grade_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_payment_id (payment_id),
  INDEX idx_receiptNo (receiptNo),
  INDEX idx_term_id (term_id),
  INDEX idx_stu_id (stu_id),
  INDEX idx_class_id (class_id),
  INDEX idx_academicyear_id (academicyear_id),
  INDEX idx_group_id (group_id)
) ENGINE=InnoDB;

CREATE TABLE scores (
  scoreid CHAR(36) PRIMARY KEY,
  date DATE,
  classscore INT,
  examsscore INT,
  totalscores INT,
  grade VARCHAR(10),
  subject_id CHAR(36) NOT NULL,
  student_id CHAR(36) NOT NULL,
  academic_id CHAR(36) NOT NULL,
  class_id INT NOT NULL,
  termid CHAR(36) NOT NULL,
  grade_id CHAR(36) NOT NULL,
  FOREIGN KEY (subject_id) REFERENCES subjects(sub_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (student_id) REFERENCES student(st_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (academic_id) REFERENCES Academic(year_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (class_id) REFERENCES class(classid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (termid) REFERENCES term(termid) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (grade_id) REFERENCES grade(grade_id) ON DELETE CASCADE ON UPDATE CASCADE,
  INDEX idx_scoreid (scoreid),
  INDEX idx_subject_id (subject_id),
  INDEX idx_student_id (student_id),
  INDEX idx_academic_id (academic_id),
  INDEX idx_class_id (class_id),
  INDEX idx_termid (termid),
  INDEX idx_grade_id (grade_id)
) ENGINE=InnoDB;

-- Sample INSERT statements for testing

-- Insert grades
INSERT INTO grade (grade_id, grade) VALUES ('550e8400-e29b-41d4-a716-446655440000', 'Grade 1');
INSERT INTO grade (grade_id, grade) VALUES ('550e8400-e29b-41d4-a716-446655440001', 'Grade 2');

-- Insert classes
INSERT INTO class (classid, classname) VALUES (1, 'Class A');
INSERT INTO class (classid, classname) VALUES (2, 'Class B');
subjects
-- Insert 
INSERT INTO subjects (sub_id, subject) VALUES ('550e8400-e29b-41d4-a716-446655440002', 'Mathematics');
INSERT INTO subjects (sub_id, subject) VALUES ('550e8400-e29b-41d4-a716-446655440003', 'English');


INSERT INTO Teachers (teacherid, teacher_name) VALUES ('550e8400-e29b-41d4-a716-446655440004', 'John Doe');
INSERT INTO Teachers (teacherid, teacher_name) VALUES ('550e8400-e29b-41d4-a716-446655440005', 'Jane Smith');


INSERT INTO Academic (year_id, aca_year) VALUES ('550e8400-e29b-41d4-a716-446655440006', '2023-2024');


INSERT INTO term (termid, term, academic_yearid) VALUES ('550e8400-e29b-41d4-a716-446655440007', 'Term 1', '550e8400-e29b-41d4-a716-446655440006');


INSERT INTO student (st_id, regnumber, fullname, dob, gender, Status, group_id, classid) VALUES ('550e8400-e29b-41d4-a716-446655440008', 'REG001', 'Alice Johnson', '2010-01-01', 'Female', 'Active', '550e8400-e29b-41d4-a716-446655440000', 1);


INSERT INTO subject_teachers (teacherid, subject_id) VALUES ('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440002');



INSERT INTO Bill (bill_id, bill_title) VALUES ('550e8400-e29b-41d4-a716-446655440010', 'Tuition Fee');


INSnsert bill detailsERT INTO Bill_detail (bill_detail_id, bill_id, description, Amount) VALUES ('550e8400-e29b-41d4-a716-446655440011', '550e8400-e29b-41d4-a716-446655440010', 'Monthly Tuition', 500.00);

- Insert issued bills
INSERT INTO studentsissuedBills (st_assid_id, bill_id, stu_id, classid, term_id, group_id, AcademicYearid) VALUES ('550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440010', '550e8400-e29b-41d4-a716-446655440008', 1, '550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440000', '550e8400-e29b-41d4-a716-446655440006');


INSERT INTO Payment (payment_id, Amount, receiptNo, modeofPayment, Paidby, Date, term_id, stu_id, class_id, academicyear_id, group_id) VALUES ('550e8400-e29b-41d4-a716-446655440013', 500.00, 'REC001', 'Cash', 'Parent', '2023-09-01', '550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440008', 1, '550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440000');


INSERT INTO scores (scoreid, date, classscore, examsscore, totalscores, grade, subject_id, student_id, academic_id, class_id, termid, grade_id) VALUES ('550e8400-e29b-41d4-a716-446655440014', '2023-09-15', 80, 90, 170, 'A', '550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440006', 1, '550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440000');
