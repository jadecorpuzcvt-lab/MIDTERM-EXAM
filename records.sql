INSERT INTO suppliers (name, contact_person, phone, email) VALUES
  ('PharmaCorp PH', 'Juan Reyes',   '09171234567', 'juan@pharmacorp.ph'),
  ('MedSource Inc.', 'Ana Santos',  '09281234567', 'ana@medsource.ph'),
  ('HealthPlus Dist.','Karlo Diaz', '09391234567', 'karlo@healthplus.ph');

INSERT INTO medicines (name, category, price, stock_qty, expiry_date, supplier_id) VALUES
  ('Amoxicillin 500mg', 'Antibiotic',    15.00, 200, '2026-12-31', 1),
  ('Paracetamol 500mg', 'Analgesic',      5.00, 500, '2027-06-30', 2),
  ('Metformin 850mg',   'Antidiabetic',  12.00, 150, '2026-09-30', 1),
  ('Amlodipine 5mg',    'Antihypertensive',18.50, 80, '2026-11-30', 3),
  ('Cetirizine 10mg',   'Antihistamine',  8.00, 120, '2027-03-31', 2);

INSERT INTO customers (full_name, phone, email, date_registered) VALUES
  ('Maria Clara Santos', '09171112222', 'maria@email.com', '2024-01-15'),
  ('Jose Rizal Dela Cruz','09282223333','jose@email.com',  '2024-02-20'),
  ('Ana Bonifacio Lopez', '09393334444','ana@email.com',   '2024-03-10');

INSERT INTO prescriptions (customer_id, doctor_name, issue_date, notes) VALUES
  (1, 'Dr. Pedro Santos', '2024-05-01', 'Take amoxicillin 500mg twice a day for 7 days'),
  (2, 'Dr. Luz Diaz',     '2024-05-10', 'Metformin 850mg once daily with meals'),
  (3, 'Dr. Ramon Cruz',   '2024-05-15', 'Amlodipine 5mg once daily');

INSERT INTO sales (customer_id, medicine_id, prescription_id, quantity, total_price, sale_date) VALUES
  (1, 1, 1, 14,  210.00, '2024-05-02 10:30:00'),
  (2, 3, 2, 30,  360.00, '2024-05-11 14:00:00'),
  (3, 4, 3, 30,  555.00, '2024-05-16 09:15:00'),
  (1, 2, NULL, 10,  50.00, '2024-05-18 16:00:00'),
  (2, 5, NULL,  5,  40.00, '2024-05-20 11:45:00');