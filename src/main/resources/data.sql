CREATE TABLE IF NOT EXISTS services (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS shops (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(255) NOT NULL,
  points INT
);

CREATE TABLE IF NOT EXISTS transactions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    price DOUBLE NOT NULL,
    created_date DATE,
    created_time TIME,
    userId BIGINT,
    FOREIGN KEY (userId) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS meetings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    meet_date DATE,
    meet_hour TIME,
    status VARCHAR(255) NOT NULL,
    userId BIGINT,
    shopId BIGINT,
    serviceId BIGINT,
    FOREIGN KEY (userId) REFERENCES users(id),
    FOREIGN KEY (shopId) REFERENCES shops(id),
    FOREIGN KEY (serviceId) REFERENCES services(id)
);

INSERT INTO services (name) VALUES
('Fruits et Légumes'),
('Viande'),
('Poissons'),
('Fromage'),
('Pains'),
('Laitages'),
('Bonbons'),
('Chocolat');

INSERT INTO shops (name) VALUES ('Chez Marie');

INSERT INTO users (name, email, phone, points) VALUES
('Kris', 'kris@homemail.com', '0667678889', 250),
('Toriel', 'toriel@homemail.com', '06969420420', 750),
('Noelle', 'snowelle@homemail.com', '0657847564', 320),
('Susie', 'susie@homemail.com', '0684749475', 80),
('Sans', 'sans.dundertale@homemail.com', '0601010101', 1360);

INSERT INTO transactions (price, created_date, created_time, userId) VALUES
(2.50, '2010-01-04', '07:37:00', 1),
(28.80, '2010-01-04', '13:42:00', 2),
(12.20, '2010-01-04', '16:42:00', 3);

INSERT INTO meetings (meet_date, meet_hour, status, userId, shopId, serviceId) VALUES
('2010-01-06', '08:30:00', 'pending', 1, 1, 6),
('2010-01-02', '11:30:00', 'finished', 2, 1, 7);
