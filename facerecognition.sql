-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS adv_face_recognition_sys_db;

-- Switch to the database
USE adv_face_recognition_sys_db;

-- Create the faces table with all necessary columns
CREATE TABLE IF NOT EXISTS faces (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    embedding BLOB NOT NULL,
    image LONGBLOB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create an index for faster name-based queries
CREATE INDEX idx_name ON faces (name);