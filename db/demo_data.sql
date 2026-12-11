-- Demo data for the Evently presentation. Quezon City University (QCU) events.
-- Run after schema.sql. Wipes the demo rows first, so it can be re-run any time.
--
--   mysql -u root -p evently_db < db\demo_data.sql
--
-- Accounts (password for all: admin123)
--   admin   ADMIN  approved, active
--   staff1  STAFF  approved, active
--   staff2  STAFF  approved, INACTIVE      (demo: deactivate / activate)
--   staff3  STAFF  pending approval        (demo: Manage Users > Approve)
--   staff4  STAFF  pending approval
--
-- Events cover every state the apps can show:
--   1  in progress now        dashboard live: inside, checked out, not arrived, reviews
--   2  upcoming, open         tickets emailed and not emailed
--   3  finished, reviewed     full turnout, ratings 4-5
--   4  upcoming, open         registration_deadline is NULL
--   5  upcoming, FULL         capacity 5, 5 tickets
--   6  upcoming, closed       deadline passed but event not started (not open, not ended)
--   7  finished, no reviews   review requests sent, nobody rated
--   8  upcoming, empty        no registrations and no organizer
--   9  upcoming, open         many registrations
--   10 upcoming, open         none emailed yet
--   11 finished, lots of rows mixed ratings 2-5, two no-shows
--   12 upcoming, open         large capacity
--
-- Handy ticket IDs for the mobile scanner demo:
--   checked in, still inside    00000001-0001-4000-8000-000000000005
--   checked in and out          00000001-0001-4000-8000-000000000001
--   not arrived, can check in   00000001-0001-4000-8000-000000000011
--   not emailed, scan refused   00000001-0001-4000-8000-000000000012

USE evently_db;

-- Clean in reverse order of foreign keys, then restart the id counters.
DELETE FROM reviews;
DELETE FROM tickets;
DELETE FROM event_organizers;
DELETE FROM organizers;
DELETE FROM attendees;
DELETE FROM events;
DELETE FROM activity_log;
DELETE FROM users WHERE username IN ('admin', 'staff1', 'staff2', 'staff3', 'staff4');

ALTER TABLE reviews AUTO_INCREMENT = 1;
ALTER TABLE tickets AUTO_INCREMENT = 1;
ALTER TABLE organizers AUTO_INCREMENT = 1;
ALTER TABLE attendees AUTO_INCREMENT = 1;
ALTER TABLE events AUTO_INCREMENT = 1;
ALTER TABLE activity_log AUTO_INCREMENT = 1;
ALTER TABLE users AUTO_INCREMENT = 1;

-- Password hash is bcrypt for "admin123".
-- Every account has a birthdate so the Manage Users column is never blank.
INSERT INTO users (username, password, email, first_name, last_name, birthdate, role, is_active, is_approved) VALUES
('admin', '$2a$11$Zq5hVFTuuSmfdyUiCX9M7.CpLHM7iTkdmGHRGRKlpLYbJU6aZ8LVq', 'admin@qcu.edu.ph', 'Evently', 'Admin', '1995-01-15', 'ADMIN', TRUE, TRUE),
('staff1', '$2a$11$Zq5hVFTuuSmfdyUiCX9M7.CpLHM7iTkdmGHRGRKlpLYbJU6aZ8LVq', 'staff1@qcu.edu.ph', 'Staff', 'One', '1998-06-14', 'STAFF', TRUE, TRUE),
('staff2', '$2a$11$Zq5hVFTuuSmfdyUiCX9M7.CpLHM7iTkdmGHRGRKlpLYbJU6aZ8LVq', 'staff2@qcu.edu.ph', 'Staff', 'Two', '1997-11-03', 'STAFF', FALSE, TRUE),
('staff3', '$2a$11$Zq5hVFTuuSmfdyUiCX9M7.CpLHM7iTkdmGHRGRKlpLYbJU6aZ8LVq', 'staff3@qcu.edu.ph', 'Staff', 'Three', '2000-02-21', 'STAFF', TRUE, FALSE),
('staff4', '$2a$11$Zq5hVFTuuSmfdyUiCX9M7.CpLHM7iTkdmGHRGRKlpLYbJU6aZ8LVq', 'staff4@qcu.edu.ph', 'Staff', 'Four', '1999-09-08', 'STAFF', TRUE, FALSE);

INSERT INTO events (event_id, name, venue, description, event_date, capacity, registration_deadline) VALUES
(1, 'QCU TechFest 2026: Code for the Community', 'San Bartolome Campus Auditorium', 'Annual tech conference of the Association of Computer Studies Students (ACSS) with talks on AI, web development, and campus tech projects.', NOW() - INTERVAL 2 HOUR, 150, NOW() - INTERVAL 3 HOUR),
(2, 'JPCS Hackathon: AI Para sa Bayan', 'Belmonte Hall Tech Lab 204', 'Hands-on coding challenge organized by the Junior Philippine Computer Society (JPCS - QCU). Teams build small AI tools for student services.', DATE_ADD(CURDATE(), INTERVAL 4 DAY) + INTERVAL 9 HOUR, 30, DATE_ADD(CURDATE(), INTERVAL 3 DAY) + INTERVAL 9 HOUR),
(3, 'QCU Freshmen Leadership Summit', 'QCU Gymnasium', 'University-wide leadership orientation and club recruitment hosted by the Supreme Student Council (SSC).', DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 8 HOUR, 200, DATE_ADD(CURDATE(), INTERVAL -6 DAY) + INTERVAL 8 HOUR),
(4, 'Peer Facilitators Mental Health and Wellness Assembly', 'Auditorium Audio-Visual Room', 'Interactive workshop on student well-being, stress management, and campus resilience organized by the QCU Peer Facilitators Circle.', DATE_ADD(CURDATE(), INTERVAL 10 DAY) + INTERVAL 13 HOUR, 50, NULL),
(5, 'QCU Intramurals 2026: Opening Ceremony', 'QCU Main Grounds', 'Parade of colleges and opening program of the university intramurals, hosted by the University Sports Council.', DATE_ADD(CURDATE(), INTERVAL 14 DAY) + INTERVAL 7 HOUR, 5, NULL),
(6, 'SSC General Assembly: Balik-Eskwela', 'QCU Gymnasium', 'First general assembly of the semester for all QCU students, with updates on student services and fees.', DATE_ADD(CURDATE(), INTERVAL 2 DAY) + INTERVAL 9 HOUR, 80, DATE_ADD(CURDATE(), INTERVAL -2 DAY) + INTERVAL 17 HOUR),
(7, 'QCU Red Cross Youth First Aid Training', 'Belmonte Hall Room 301', 'Basic first aid, bandaging, and CPR orientation facilitated by the QCU Red Cross Youth.', DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 8 HOUR, 40, DATE_ADD(CURDATE(), INTERVAL -22 DAY) + INTERVAL 8 HOUR),
(8, 'CCS Capstone Defense Orientation', 'Belmonte Hall Auditorium', 'Briefing for graduating Computer Studies students on capstone requirements, defense schedule, and panel rules.', DATE_ADD(CURDATE(), INTERVAL 21 DAY) + INTERVAL 10 HOUR, 120, NULL),
(9, 'QCU Debate Society: Inter-College Debate Cup', 'San Bartolome Campus Room 205', 'Elimination rounds and finals of the annual inter-college debate tournament of the QCU Debate Society.', DATE_ADD(CURDATE(), INTERVAL 7 DAY) + INTERVAL 13 HOUR, 60, DATE_ADD(CURDATE(), INTERVAL 5 DAY) + INTERVAL 23 HOUR),
(10, 'QCU Chorale and Dance Troupe Concert: Himig at Galaw', 'QCU Auditorium', 'Evening concert featuring the QCU Chorale and the QCU Dance Troupe, presented by the Cultural Affairs Office.', DATE_ADD(CURDATE(), INTERVAL 30 DAY) + INTERVAL 18 HOUR, 100, DATE_ADD(CURDATE(), INTERVAL 27 DAY) + INTERVAL 18 HOUR),
(11, 'QCU NSTP Culmination 2025', 'QCU Gymnasium', 'Closing ceremony of the NSTP program with recognition of outstanding groups and community projects.', DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR, 60, DATE_ADD(CURDATE(), INTERVAL -122 DAY) + INTERVAL 8 HOUR),
(12, 'QCU Research Congress 2026', 'San Bartolome Campus Auditorium', 'Presentation of faculty and student research papers, hosted by the Research, Development and Extension Office.', DATE_ADD(CURDATE(), INTERVAL 45 DAY) + INTERVAL 8 HOUR, 250, DATE_ADD(CURDATE(), INTERVAL 40 DAY) + INTERVAL 17 HOUR);

INSERT INTO organizers (organizer_id, full_name, email, phone, organization) VALUES
(1, 'Danica Rose Bautista', 'danica.bautista@qcu.edu.ph', '09171234567', 'Association of Computer Studies Students (ACSS)'),
(2, 'Joshua Gabriel Santos', 'joshua.santos@qcu.edu.ph', '09189876543', 'Junior Philippine Computer Society (JPCS - QCU)'),
(3, 'Patricia Marie Macaraeg', 'patricia.macaraeg@qcu.edu.ph', '09223334455', 'QCU Supreme Student Council (SSC)'),
(4, 'Christian Dave Del Rosario', 'christian.delrosario@qcu.edu.ph', '09051112233', 'QCU Peer Facilitators Circle'),
(5, 'Nicole Angela Tolentino', 'nicole.tolentino@qcu.edu.ph', '09995556677', 'QCU Red Cross Youth'),
(6, 'Mark Angelo Villareal', 'mark.villareal@qcu.edu.ph', '09176543210', 'Association of Computer Studies Students (ACSS)'),
(7, 'Rafael Luis Mendoza', 'rafael.mendoza@qcu.edu.ph', '09173334455', 'QCU Debate Society'),
(8, 'Bianca Marie Corpuz', 'bianca.corpuz@qcu.edu.ph', '09287778899', 'QCU Cultural Affairs Office'),
(9, 'Emmanuel Joseph Ramos', 'emmanuel.ramos@qcu.edu.ph', '09156667788', 'QCU University Sports Council'),
(10, 'Liza Mae Fernandez', 'liza.fernandez@qcu.edu.ph', '09098889900', 'QCU NSTP Office'),
(11, 'Alberto Reyes', 'alberto.reyes@qcu.edu.ph', '09215556677', 'QCU Research, Development and Extension Office');

-- Event 8 has no organizer on purpose, to show the empty state.
INSERT INTO event_organizers (event_id, organizer_id) VALUES
(1, 1),
(1, 6),
(2, 2),
(3, 3),
(4, 4),
(5, 9),
(6, 3),
(7, 5),
(9, 7),
(10, 8),
(11, 10),
(12, 11);

INSERT INTO attendees (attendee_id, first_name, last_name, email, birthdate) VALUES
(1, 'Juan Carlos', 'Dela Cruz', 'juancarlos.delacruz@gmail.com', '2004-03-15'),
(2, 'Maria Kristina', 'Santos', 'maria.santos2004@yahoo.com', '2004-07-22'),
(3, 'Joshua Miguel', 'Reyes', 'joshua.reyes.qcu@gmail.com', '2003-11-09'),
(4, 'Alyssa Nicole', 'Ramos', 'alyssa.ramos@outlook.com', '2005-01-30'),
(5, 'Gabriel Paul', 'Villanueva', 'gabriel.villanueva@gmail.com', '2003-09-18'),
(6, 'Bea Bianca', 'Mendoza', 'bea.mendoza@gmail.com', '2004-05-12'),
(7, 'John Patrick', 'Garcia', 'johnpatrick.garcia@yahoo.com', '2003-12-05'),
(8, 'Sofia Louise', 'Fernandez', 'sofia.fernandez@gmail.com', '2005-04-19'),
(9, 'Christian Mark', 'Bautista', 'christian.bautista@outlook.com', '2002-10-25'),
(10, 'Kimberly Anne', 'Aquino', 'kimberly.aquino@gmail.com', '2004-08-14'),
(11, 'Angelo Joseph', 'Ocampo', 'angelo.ocampo@gmail.com', '2003-06-20'),
(12, 'Christine Joy', 'Castro', 'christinejoy.castro@yahoo.com', '2005-02-17'),
(13, 'Paolo Enrico', 'Salazar', 'paolo.salazar@gmail.com', '2004-11-28'),
(14, 'Maricar', 'Evangelista', 'maricar.evangelista@outlook.com', '2003-04-03'),
(15, 'Jerico Nathaniel', 'Dizon', 'jerico.dizon@gmail.com', '2004-09-08'),
(16, 'Rochelle Marie', 'Navarro', 'rochelle.navarro@yahoo.com', '2005-08-21'),
(17, 'Dominic Rafael', 'Pascual', 'dominic.pascual@gmail.com', '2003-03-11'),
(18, 'Katherine Mae', 'Soriano', 'katherine.soriano@gmail.com', '2004-12-04'),
(19, 'Lance Francis', 'David', 'lance.david@outlook.com', '2005-05-29'),
(20, 'Angelica Rose', 'Dimaculangan', 'angelica.dimaculangan@gmail.com', '2004-01-16'),
(21, 'Mark Joseph', 'Estrella', 'mark.estrella@gmail.com', '2003-07-07'),
(22, 'Hannah Grace', 'Villamor', 'hannah.villamor@yahoo.com', '2005-06-23'),
(23, 'Cedrick James', 'Lim', 'cedrick.lim@gmail.com', '2004-02-09'),
(24, 'Patricia Anne', 'Gonzales', 'patricia.gonzales@outlook.com', '2003-10-14'),
(25, 'Emmanuel Dave', 'Roxas', 'emmanuel.roxas@gmail.com', '2005-03-27'),
(26, 'Jasmine Faith', 'Alcantara', 'jasmine.alcantara@yahoo.com', '2004-06-01'),
(27, 'Ramon Luis', 'Delos Santos', 'ramon.delossantos@gmail.com', '2003-01-19'),
(28, 'Ella Marie', 'Bacani', 'ella.bacani@outlook.com', '2005-09-05'),
(29, 'Kenneth Gabriel', 'Uy', 'kenneth.uy@gmail.com', '2004-04-11'),
(30, 'Trisha Mae', 'Valdez', 'trisha.valdez@yahoo.com', '2003-08-30'),
(31, 'Adrian Paul', 'Manalo', 'adrian.manalo@gmail.com', '2005-11-02'),
(32, 'Joyce Anne', 'Panganiban', 'joyce.panganiban@outlook.com', '2004-12-21'),
(33, 'Neil Vincent', 'Chavez', 'neil.chavez@gmail.com', '2003-05-16'),
(34, 'Camille Rose', 'Arellano', 'camille.arellano@yahoo.com', '2005-07-08'),
(35, 'Jerome Patrick', 'Rivera', 'jerome.rivera@gmail.com', '2004-10-03'),
(36, 'Ana Sofia', 'Bautista', 'ana.bautista@outlook.com', '2003-02-25'),
(37, 'Lorenz Miguel', 'Tan', 'lorenz.tan@gmail.com', '2005-08-12'),
(38, 'Diane Kaye', 'Alonzo', 'diane.alonzo@yahoo.com', '2004-01-07'),
(39, 'Ralph Lauren', 'Mercado', 'ralph.mercado@gmail.com', '2003-04-29'),
(40, 'Kristine Joy', 'Buenaventura', 'kristine.buenaventura@outlook.com', '2005-10-18');

-- EVENT 1: in progress. 4 already left, 6 still inside, 4 have not arrived.
-- 3 of the people who left already sent a review.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000001-0001-4000-8000-000000000001', 1, 1, TRUE, TRUE, NOW() - INTERVAL 180 MINUTE, NOW() - INTERVAL 60 MINUTE),
('00000001-0002-4000-8000-000000000002', 2, 1, TRUE, TRUE, NOW() - INTERVAL 165 MINUTE, NOW() - INTERVAL 50 MINUTE),
('00000001-0003-4000-8000-000000000003', 3, 1, TRUE, TRUE, NOW() - INTERVAL 150 MINUTE, NOW() - INTERVAL 40 MINUTE),
('00000001-0004-4000-8000-000000000004', 4, 1, TRUE, FALSE, NOW() - INTERVAL 135 MINUTE, NOW() - INTERVAL 20 MINUTE),
('00000001-0005-4000-8000-000000000005', 5, 1, TRUE, FALSE, NOW() - INTERVAL 120 MINUTE, NULL),
('00000001-0006-4000-8000-000000000006', 6, 1, TRUE, FALSE, NOW() - INTERVAL 105 MINUTE, NULL),
('00000001-0007-4000-8000-000000000007', 7, 1, TRUE, FALSE, NOW() - INTERVAL 90 MINUTE, NULL),
('00000001-0008-4000-8000-000000000008', 8, 1, TRUE, FALSE, NOW() - INTERVAL 70 MINUTE, NULL),
('00000001-0009-4000-8000-000000000009', 9, 1, TRUE, FALSE, NOW() - INTERVAL 45 MINUTE, NULL),
('00000001-0010-4000-8000-000000000010', 10, 1, TRUE, FALSE, NOW() - INTERVAL 20 MINUTE, NULL),
('00000001-0011-4000-8000-000000000011', 11, 1, TRUE, FALSE, NULL, NULL),
('00000001-0012-4000-8000-000000000012', 12, 1, FALSE, FALSE, NULL, NULL),
('00000001-0013-4000-8000-000000000013', 13, 1, FALSE, FALSE, NULL, NULL),
('00000001-0014-4000-8000-000000000014', 14, 1, TRUE, FALSE, NULL, NULL);

-- EVENT 2: upcoming hackathon. 3 tickets emailed, 5 still waiting.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000002-0001-4000-8000-000000000001', 15, 2, TRUE, FALSE, NULL, NULL),
('00000002-0002-4000-8000-000000000002', 16, 2, TRUE, FALSE, NULL, NULL),
('00000002-0003-4000-8000-000000000003', 17, 2, TRUE, FALSE, NULL, NULL),
('00000002-0004-4000-8000-000000000004', 18, 2, FALSE, FALSE, NULL, NULL),
('00000002-0005-4000-8000-000000000005', 19, 2, FALSE, FALSE, NULL, NULL),
('00000002-0006-4000-8000-000000000006', 20, 2, FALSE, FALSE, NULL, NULL),
('00000002-0007-4000-8000-000000000007', 21, 2, FALSE, FALSE, NULL, NULL),
('00000002-0008-4000-8000-000000000008', 1, 2, FALSE, FALSE, NULL, NULL);

-- EVENT 3: finished summit. Everyone came, everyone left, 4 reviews.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000003-0001-4000-8000-000000000001', 22, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 8 HOUR, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 13 HOUR),
('00000003-0002-4000-8000-000000000002', 23, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 8 HOUR + INTERVAL 15 MINUTE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 14 HOUR),
('00000003-0003-4000-8000-000000000003', 24, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 8 HOUR + INTERVAL 40 MINUTE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 13 HOUR),
('00000003-0004-4000-8000-000000000004', 25, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 9 HOUR, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 15 HOUR),
('00000003-0005-4000-8000-000000000005', 26, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 9 HOUR + INTERVAL 20 MINUTE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 14 HOUR),
('00000003-0006-4000-8000-000000000006', 27, 3, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 9 HOUR + INTERVAL 50 MINUTE, DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 15 HOUR);

-- EVENT 4: upcoming, no registration deadline set.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000004-0001-4000-8000-000000000001', 28, 4, FALSE, FALSE, NULL, NULL),
('00000004-0002-4000-8000-000000000002', 29, 4, FALSE, FALSE, NULL, NULL),
('00000004-0003-4000-8000-000000000003', 30, 4, FALSE, FALSE, NULL, NULL);

-- EVENT 5: FULL. Capacity 5, five registrations, so the website shows Full.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000005-0001-4000-8000-000000000001', 31, 5, TRUE, FALSE, NULL, NULL),
('00000005-0002-4000-8000-000000000002', 32, 5, TRUE, FALSE, NULL, NULL),
('00000005-0003-4000-8000-000000000003', 33, 5, TRUE, FALSE, NULL, NULL),
('00000005-0004-4000-8000-000000000004', 34, 5, TRUE, FALSE, NULL, NULL),
('00000005-0005-4000-8000-000000000005', 35, 5, FALSE, FALSE, NULL, NULL);

-- EVENT 6: deadline already passed, event still upcoming, so it is closed but not full.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000006-0001-4000-8000-000000000001', 36, 6, TRUE, FALSE, NULL, NULL),
('00000006-0002-4000-8000-000000000002', 37, 6, TRUE, FALSE, NULL, NULL),
('00000006-0003-4000-8000-000000000003', 38, 6, TRUE, FALSE, NULL, NULL),
('00000006-0004-4000-8000-000000000004', 39, 6, FALSE, FALSE, NULL, NULL),
('00000006-0005-4000-8000-000000000005', 40, 6, FALSE, FALSE, NULL, NULL),
('00000006-0006-4000-8000-000000000006', 14, 6, FALSE, FALSE, NULL, NULL);

-- EVENT 7: finished training. 4 came and left, 2 no-shows, review requests sent, no ratings.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000007-0001-4000-8000-000000000001', 1, 7, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 8 HOUR, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 12 HOUR),
('00000007-0002-4000-8000-000000000002', 2, 7, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 8 HOUR + INTERVAL 10 MINUTE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 12 HOUR),
('00000007-0003-4000-8000-000000000003', 3, 7, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 8 HOUR + INTERVAL 25 MINUTE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 12 HOUR),
('00000007-0004-4000-8000-000000000004', 4, 7, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 9 HOUR, DATE_ADD(CURDATE(), INTERVAL -20 DAY) + INTERVAL 12 HOUR),
('00000007-0005-4000-8000-000000000005', 5, 7, TRUE, FALSE, NULL, NULL),
('00000007-0006-4000-8000-000000000006', 6, 7, TRUE, FALSE, NULL, NULL);

-- EVENT 8 has no tickets on purpose, to show the empty attendee list.

-- EVENT 9: upcoming debate cup, 12 registered, half emailed.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000009-0001-4000-8000-000000000001', 7, 9, TRUE, FALSE, NULL, NULL),
('00000009-0002-4000-8000-000000000002', 8, 9, TRUE, FALSE, NULL, NULL),
('00000009-0003-4000-8000-000000000003', 9, 9, TRUE, FALSE, NULL, NULL),
('00000009-0004-4000-8000-000000000004', 10, 9, TRUE, FALSE, NULL, NULL),
('00000009-0005-4000-8000-000000000005', 11, 9, TRUE, FALSE, NULL, NULL),
('00000009-0006-4000-8000-000000000006', 12, 9, TRUE, FALSE, NULL, NULL),
('00000009-0007-4000-8000-000000000007', 13, 9, FALSE, FALSE, NULL, NULL),
('00000009-0008-4000-8000-000000000008', 15, 9, FALSE, FALSE, NULL, NULL),
('00000009-0009-4000-8000-000000000009', 16, 9, FALSE, FALSE, NULL, NULL),
('00000009-0010-4000-8000-000000000010', 17, 9, FALSE, FALSE, NULL, NULL),
('00000009-0011-4000-8000-000000000011', 18, 9, FALSE, FALSE, NULL, NULL),
('00000009-0012-4000-8000-000000000012', 19, 9, FALSE, FALSE, NULL, NULL);

-- EVENT 10: upcoming concert, nobody emailed yet.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000010-0001-4000-8000-000000000001', 20, 10, FALSE, FALSE, NULL, NULL),
('00000010-0002-4000-8000-000000000002', 21, 10, FALSE, FALSE, NULL, NULL),
('00000010-0003-4000-8000-000000000003', 22, 10, FALSE, FALSE, NULL, NULL),
('00000010-0004-4000-8000-000000000004', 23, 10, FALSE, FALSE, NULL, NULL);

-- EVENT 11: finished NSTP culmination. 18 came and left, 2 no-shows, 14 rated.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000011-0001-4000-8000-000000000001', 24, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0002-4000-8000-000000000002', 25, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 5 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0003-4000-8000-000000000003', 26, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 10 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0004-4000-8000-000000000004', 27, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 15 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0005-4000-8000-000000000005', 28, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 20 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0006-4000-8000-000000000006', 29, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 25 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0007-4000-8000-000000000007', 30, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 30 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0008-4000-8000-000000000008', 31, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 35 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0009-4000-8000-000000000009', 32, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 40 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0010-4000-8000-000000000010', 33, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 45 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0011-4000-8000-000000000011', 34, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 50 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0012-4000-8000-000000000012', 35, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 8 HOUR + INTERVAL 55 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0013-4000-8000-000000000013', 36, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0014-4000-8000-000000000014', 37, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR + INTERVAL 5 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0015-4000-8000-000000000015', 38, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR + INTERVAL 10 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0016-4000-8000-000000000016', 39, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR + INTERVAL 15 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0017-4000-8000-000000000017', 40, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR + INTERVAL 20 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0018-4000-8000-000000000018', 1, 11, TRUE, TRUE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 9 HOUR + INTERVAL 25 MINUTE, DATE_ADD(CURDATE(), INTERVAL -120 DAY) + INTERVAL 12 HOUR),
('00000011-0019-4000-8000-000000000019', 2, 11, TRUE, FALSE, NULL, NULL),
('00000011-0020-4000-8000-000000000020', 3, 11, TRUE, FALSE, NULL, NULL);

-- EVENT 12: upcoming research congress, 10 registered, 5 emailed.
INSERT INTO tickets (ticket_id, attendee_id, event_id, ticket_emailed, review_emailed, checked_in_at, checked_out_at) VALUES
('00000012-0001-4000-8000-000000000001', 4, 12, TRUE, FALSE, NULL, NULL),
('00000012-0002-4000-8000-000000000002', 5, 12, TRUE, FALSE, NULL, NULL),
('00000012-0003-4000-8000-000000000003', 6, 12, TRUE, FALSE, NULL, NULL),
('00000012-0004-4000-8000-000000000004', 7, 12, TRUE, FALSE, NULL, NULL),
('00000012-0005-4000-8000-000000000005', 8, 12, TRUE, FALSE, NULL, NULL),
('00000012-0006-4000-8000-000000000006', 9, 12, FALSE, FALSE, NULL, NULL),
('00000012-0007-4000-8000-000000000007', 10, 12, FALSE, FALSE, NULL, NULL),
('00000012-0008-4000-8000-000000000008', 11, 12, FALSE, FALSE, NULL, NULL),
('00000012-0009-4000-8000-000000000009', 12, 12, FALSE, FALSE, NULL, NULL),
('00000012-0010-4000-8000-000000000010', 13, 12, FALSE, FALSE, NULL, NULL);

-- Reviews. Only tickets that were checked in.
INSERT INTO reviews (ticket_id, rating, comment, submitted_at) VALUES
('00000001-0001-4000-8000-000000000001', 5, 'Napakabilis ng QR check-in sa entrance, very organized ng ACSS.', NOW() - INTERVAL 40 MINUTE),
('00000001-0002-4000-8000-000000000002', 4, 'Maganda ang keynote tungkol sa AI, pero masikip ang parking sa San Bartolome.', NOW() - INTERVAL 35 MINUTE),
('00000001-0003-4000-8000-000000000003', 5, 'Solid ang talks at freebies. Sana yearly na ito.', NOW() - INTERVAL 25 MINUTE),
('00000003-0001-4000-8000-000000000001', 5, 'Inspiring ang leadership talks ng SSC. Looking forward sa next summit.', DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 16 HOUR),
('00000003-0002-4000-8000-000000000002', 5, 'Very engaging ang icebreakers, ramdam ang welcome sa freshmen.', DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 16 HOUR),
('00000003-0003-4000-8000-000000000003', 4, 'Ayos ang flow ng program, pero mainit sa gymnasium pag hapon.', DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 17 HOUR),
('00000003-0004-4000-8000-000000000004', 4, 'Clear ang directions at maraming clubs na nakita ko.', DATE_ADD(CURDATE(), INTERVAL -4 DAY) + INTERVAL 17 HOUR),
('00000011-0001-4000-8000-000000000001', 5, 'Maayos ang culmination, ramdam ang pagod pero worth it ang NSTP.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 9 HOUR),
('00000011-0002-4000-8000-000000000002', 5, 'Maganda ang community projects na pinakita ng bawat grupo.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 9 HOUR),
('00000011-0003-4000-8000-000000000003', 5, 'Great venue setup and sound system sa gym.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 10 HOUR),
('00000011-0004-4000-8000-000000000004', 5, 'Sulit ang pagod, ang ganda ng presentations.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 10 HOUR),
('00000011-0005-4000-8000-000000000005', 5, 'Well organized ang registration at attendance.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 11 HOUR),
('00000011-0006-4000-8000-000000000006', 4, 'Okay naman, sana mas maaga ang start para hindi natagalan.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 11 HOUR),
('00000011-0007-4000-8000-000000000007', 4, 'Maganda ang program pero medyo mahaba ang waiting time.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 12 HOUR),
('00000011-0008-4000-8000-000000000008', 4, 'Nice experience overall, friendly ang staff.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 12 HOUR),
('00000011-0009-4000-8000-000000000009', 4, 'Appreciated the recognition part, though mainit sa loob.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 13 HOUR),
('00000011-0010-4000-8000-000000000010', 3, 'Okay lang. Medyo magulo ang seating arrangement.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 13 HOUR),
('00000011-0011-4000-8000-000000000011', 3, 'Nagtagal ang program, sana mas maikli ang speeches.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 14 HOUR),
('00000011-0012-4000-8000-000000000012', 5, 'Galing ng mga NSTP groups, very informative ang booths.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 14 HOUR),
('00000011-0013-4000-8000-000000000013', 4, 'Good event, pero kulang ang upuan sa gym.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 15 HOUR),
('00000011-0014-4000-8000-000000000014', 2, 'Ilang beses na-pause ang program, sana mas maayos next time.', DATE_ADD(CURDATE(), INTERVAL -119 DAY) + INTERVAL 15 HOUR);

-- Activity log. The dashboard merges this with check-ins, check-outs, and reviews.
INSERT INTO activity_log (entity, message, created_at) VALUES
('users', 'Admin ''admin'' created account ''staff1''.', NOW() - INTERVAL 12 DAY),
('users', 'Admin ''admin'' approved account ''staff1''.', NOW() - INTERVAL 12 DAY),
('events', 'Added event ''QCU Research Congress 2026''.', NOW() - INTERVAL 9 DAY),
('users', 'Admin ''admin'' deactivated account ''staff2''.', NOW() - INTERVAL 9 DAY),
('events', 'Added event ''QCU Debate Society: Inter-College Debate Cup''.', NOW() - INTERVAL 8 DAY),
('organizers', 'Added manager ''Rafael Luis Mendoza'' to event ''QCU Debate Society: Inter-College Debate Cup''.', NOW() - INTERVAL 8 DAY),
('events', 'Edited event ''JPCS Hackathon: AI Para sa Bayan''.', NOW() - INTERVAL 6 DAY),
('organizers', 'Added manager ''Bianca Marie Corpuz'' to event ''QCU Chorale and Dance Troupe Concert: Himig at Galaw''.', NOW() - INTERVAL 5 DAY),
('attendees', 'Added attendee ''Hannah Grace Villamor'' to event ''QCU Debate Society: Inter-College Debate Cup''.', NOW() - INTERVAL 3 DAY),
('tickets', 'Emailed ticket to Jerico Nathaniel Dizon (jerico.dizon@gmail.com) for ''JPCS Hackathon: AI Para sa Bayan''.', NOW() - INTERVAL 2 DAY),
('attendees', 'Removed attendee ''Paolo Enrico Salazar'' from event ''SSC General Assembly: Balik-Eskwela''.', NOW() - INTERVAL 2 DAY),
('tickets', 'Emailed ticket to Dominic Rafael Pascual (dominic.pascual@gmail.com) for ''JPCS Hackathon: AI Para sa Bayan''.', NOW() - INTERVAL 1 DAY),
('reviews', 'New 5/5 review from Juan Carlos Dela Cruz for event ''QCU TechFest 2026: Code for the Community''.', NOW() - INTERVAL 40 MINUTE);
