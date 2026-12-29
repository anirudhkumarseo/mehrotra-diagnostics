CREATE TABLE IF NOT EXISTS admins(id INT AUTO_INCREMENT PRIMARY KEY,email VARCHAR(190) UNIQUE,pass VARCHAR(300));
CREATE TABLE IF NOT EXISTS services(id INT AUTO_INCREMENT PRIMARY KEY,slug VARCHAR(120) UNIQUE,name VARCHAR(150),summary TEXT,price VARCHAR(60) DEFAULT '',seo_title VARCHAR(70) DEFAULT '',seo_desc VARCHAR(170) DEFAULT '',published BOOL DEFAULT 1);
CREATE TABLE IF NOT EXISTS settings(k VARCHAR(40) PRIMARY KEY,v TEXT);
CREATE TABLE IF NOT EXISTS appointments(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(80),phone VARCHAR(15),service VARCHAR(150),day DATE,slot VARCHAR(20),message VARCHAR(500),status VARCHAR(20) DEFAULT 'new',created TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT IGNORE INTO services(slug,name,summary) VALUES
('ultrasound','Ultrasound','Sound-wave imaging of internal organs and tissues, commonly used in prenatal, abdominal and pelvic examinations.'),
('digital-x-ray','Digital X-Ray','Digital sensors give quick, clear images of bones, the chest and more.'),
('mammography','Mammography','Specialised breast X-ray that helps detect early signs of breast cancer.');
INSERT IGNORE INTO settings VALUES('headline','Clear images. Caring hands.'),('subtitle','Ultrasound, digital X-ray and mammography in Swaroop Nagar, Kanpur.'),('hero_image',''),('address','Swaroop Nagar, Kanpur, Uttar Pradesh');
