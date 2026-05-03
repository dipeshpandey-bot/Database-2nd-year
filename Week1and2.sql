CREATE TABLE contact_details (
    phone_no NUMBER(10),
    email VARCHAR2(50),
    social_link VARCHAR2(100)
);

ALTER TABLE contact_details
ADD CONSTRAINT pk_contact_details 
 PRIMARY KEY (phone_no);

 INSERT INTO contact_details (phone_no, email, social_link)
 VALUES (9843168286, 'dipeshpandey20@gmail.com', 'https://www.facebook.com/dipesh.pandey.5');

 SELECT * FROM contact_details
 WHERE phone_no = 9843168286
 AND email = 'dipeshpandey20@gmail.com';  


SELECT NUMBER, VARCHAR2,
FROM tablename
WHERE attribute > ALL (value_1, value_2);




CREATE TABLE education (
    institute_name VARCHAR2(50),
    year_passing DATE,
    Gpa NUMBER(4)
);

ALTER TABLE education
ADD CONSTRAINT pk_education  
 PRIMARY KEY (institute_name);

 INSERT INTO education (institute_name, year_passing, Gpa)
 VALUES ('NAMI International College', DATE '2027-12-12', 3.8);

 SELECT * FROM education
 WHERE institute_name = 'NAMI International College'
 AND year_passing = DATE '2027-12-12';




CREATE TABLE address (
    province VARCHAR2(10),
    district VARCHAR2(20),
    ward_no NUMBER(20)
);

ALTER TABLE address
ADD CONSTRAINT pk_address
 PRIMARY KEY (province);

INSERT INTO address (province, district, ward_no)
 VALUES ('Bagmati', 'Kathmandu', 12);

SELECT * FROM address
WHERE province = 'Bagmati'
AND district = 'Kathmandu';




 CREATE TABLE identity (
    nationality VARCHAR2(20),
    country VARCHAR2(20),
    gender VARCHAR2(10)
 );

 ALTER TABLE identity 
 ADD CONSTRAINT pk_identity 
  PRIMARY KEY (nationality); 

INSERT INTO identity (nationality, country, gender)
 VALUES ('Nepali', 'Nepal', 'Male');

SELECT * FROM identity
WHERE  nationality = 'Nepali'
AND country = 'Nepal';





SELECT * FROM product
WHERE price > 100
OR category = 'Electronics';


SELECT * FROM product
WHERE price > 10
AND price < 30; 


SELECT column, column FROM tablename
UNION
SELECT column, column FROM tablename;