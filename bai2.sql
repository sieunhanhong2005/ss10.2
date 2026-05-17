USE rikkei_clinic_db;
EXPLAIN SELECT patient_id, full_name, age, room_number
FROM patients
WHERE full_name = 'Tran Thi B';
CREATE INDEX idx_patient_name ON patients(full_name);

EXPLAIN SELECT patient_id, full_name, age, room_number
FROM patients
WHERE full_name = 'Tran Thi B';

/*
   - Cột type thay đổi từ 'ALL' -> 'ref':
   - Cột `rows` giảm từ '3' -> '1':
*/
