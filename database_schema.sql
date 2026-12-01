
CREATE DATABASE IF NOT EXISTS society_management;
USE society_management;

-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('SECRETARY','MEMBER','SECURITY_GUARD') NOT NULL,
    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
    PRIMARY KEY (user_id),
    UNIQUE KEY username (username)
);

-- 2. MEMBERS TABLE
CREATE TABLE members (
    member_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    flat_number VARCHAR(20) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    joining_date DATE DEFAULT NULL,
    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
    user_id INT DEFAULT NULL,
    PRIMARY KEY (member_id),
    UNIQUE KEY user_id (user_id),
    CONSTRAINT fk_members_users
        FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3. NOTICES TABLE
CREATE TABLE notices (
    notice_id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    notice_date DATE NOT NULL,
    created_by INT DEFAULT NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (notice_id),
    KEY created_by (created_by),
    CONSTRAINT notices_ibfk_1
        FOREIGN KEY (created_by) REFERENCES users(user_id)
);

-- 4. MAINTENANCE TABLE
CREATE TABLE maintenance (
    maintenance_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    billing_month VARCHAR(20) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    payment_status ENUM('PENDING','PAID') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 5. COMPLAINTS TABLE
CREATE TABLE complaints (
    complaint_id INT NOT NULL AUTO_INCREMENT,
    member_id INT NOT NULL,
    subject VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    complaint_date TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('PENDING','IN_PROGRESS','RESOLVED') DEFAULT 'PENDING',
    PRIMARY KEY (complaint_id),
    KEY member_id (member_id),
    CONSTRAINT complaints_ibfk_1
        FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 6. CLEANING STAFF TABLE
CREATE TABLE cleaning_staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    staff_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    duty_time VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2),
    joining_date DATE,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE'
);

-- 7. VISITOR RECORDS TABLE
CREATE TABLE visitor_records (
    visitor_id INT PRIMARY KEY AUTO_INCREMENT,
    visitor_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    flat_number VARCHAR(20) NOT NULL,
    purpose VARCHAR(255) NOT NULL,
    entry_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    exit_time TIMESTAMP NULL DEFAULT NULL,
    recorded_by INT NOT NULL,
    FOREIGN KEY (recorded_by) REFERENCES users(user_id)
);

-- 8. SOCIETY INFORMATION TABLE
CREATE TABLE IF NOT EXISTS society_information (
    id INT PRIMARY KEY,
    society_name VARCHAR(150) NOT NULL,
    society_address TEXT NOT NULL,
    total_flats INT NOT NULL,
    secretary_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15),
    email VARCHAR(100),
    about_society TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);
