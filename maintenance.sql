USE lab_loan;

CREATE TABLE maintenance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    notes TEXT NULL,
    cost DECIMAL(8,2) NOT NULL DEFAULT 0.00 CHECK (cost >= 0),
    FOREIGN KEY (equipment_id) REFERENCES equipment(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO maintenance (equipment_id, maintenance_date, notes, cost) VALUES
(1, '2026-12-15', 'Penggantian bateri penguji kabel RJ45', 35.50),
(4, '2026-12-20', 'Pembersihan papan Arduino Uno dan ujian pin', 20.00);