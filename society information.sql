USE society_management;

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