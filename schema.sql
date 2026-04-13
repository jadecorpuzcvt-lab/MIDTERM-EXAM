CREATE TABLE suppliers (
    supplier_id  INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone        VARCHAR(20),
    email        VARCHAR(100)
);

CREATE TABLE medicines (
    medicine_id  INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    category     VARCHAR(50),
    price        DECIMAL(10,2) NOT NULL,
    stock_qty    INT DEFAULT 0,
    expiry_date  DATE,
    supplier_id  INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

CREATE TABLE customers (
    customer_id      INT AUTO_INCREMENT PRIMARY KEY,
    full_name        VARCHAR(100) NOT NULL,
    phone            VARCHAR(20),
    email            VARCHAR(100),
    date_registered  DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE prescriptions (
    prescription_id  INT AUTO_INCREMENT PRIMARY KEY,
    customer_id      INT NOT NULL,
    doctor_name      VARCHAR(100),
    issue_date       DATE,
    notes            TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE sales (
    sale_id         INT AUTO_INCREMENT PRIMARY KEY,
    customer_id     INT NOT NULL,
    medicine_id     INT NOT NULL,
    prescription_id INT,
    quantity        INT NOT NULL,
    total_price     DECIMAL(10,2) NOT NULL,
    sale_date       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id)     REFERENCES customers(customer_id),
    FOREIGN KEY (medicine_id)     REFERENCES medicines(medicine_id),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(prescription_id)
);