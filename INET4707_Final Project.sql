DROP DATABASE IF EXISTS GameSocialDB;
CREATE DATABASE GameSocialDB;
USE GameSocialDB;

/* --------------TABLES-------------- */

/* Stores basic user account information */
CREATE TABLE Users (
	user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    join_date DATE NOT NULL
);

/* Stores game genres such as Action, RPG, or Sports */
CREATE TABLE Genres (
	genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE
);

/* Stores game developers */
CREATE TABLE Developers (
	developer_id INT AUTO_INCREMENT PRIMARY KEY,
    developer_name VARCHAR(100) NOT NULL UNIQUE
);

/* Stores game publishers */
CREATE TABLE Publishers (
	publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL UNIQUE
);

/* Stores gaming platforms such as PC, PS5, or Xbox */
CREATE TABLE Platforms (
	platform_id INT AUTO_INCREMENT PRIMARY KEY,
    platform_name VARCHAR(50) NOT NULL UNIQUE
);

/* Stores game information and links each game to its genre, developer, and publisher */
CREATE TABLE Games (
	game_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INT,
    genre_id INT NOT NULL,
    developer_id INT NOT NULL,
    publisher_id INT NOT NULL,
    price DECIMAL(6, 2) NOT NULL,
    FOREIGN KEY (genre_id) REFERENCES Genres(genre_id),
    FOREIGN KEY (developer_id) REFERENCES Developers(developer_id),
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);

/* Links users to the games they own or play on a specific platform */
CREATE TABLE Library (
	library_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    platform_id INT NOT NULL,
    hours_played INT DEFAULT 0,
    date_added DATE NOT NULL,
    UNIQUE (user_id, game_id, platform_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id),
    FOREIGN KEY (platform_id) REFERENCES Platforms(platform_id)
);

/* Stores user reviews and ratings for games */
CREATE TABLE Reviews (
	review_id INT AUTO_INCREMENT PRIMARY KEY,
	user_id INT NOT NULL,
    game_id INT NOT NULL,
    rating INT NOT NULL,
    review_text VARCHAR(255),
    review_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

/* Stores friendships between users */
CREATE TABLE Friends (
	friend_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    friend_user_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    date_added DATE NOT NULL,
    UNIQUE(user_id, friend_user_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (friend_user_id) REFERENCES Users(user_id)
);

/* Stores achievements that belong to specific games */
CREATE TABLE Achievements (
	achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    game_id INT NOT NULL,
    achievement_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

/* Stores which achievements each user has unlocked */
CREATE TABLE UserAchievements (
	user_achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    achievement_id INT NOT NULL,
    date_unlocked DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (achievement_id) REFERENCES Achievements(achievement_id)
);

/* Stores games users want to save for later */
CREATE TABLE Wishlists (
	wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    date_added DATE NOT NULL,
    UNIQUE (user_id, game_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

/* --------------SAMPLE DATA-------------- */

/* User Data */
INSERT INTO Users (username, email, join_date) VALUES
('trent01', 'trent01@email.com', '2025-01-01'),
('maya22', 'maya22@email.com', '2025-01-02'),
('alex88', 'alex88@email.com', '2025-01-03'),
('samplay', 'samplay@email.com', '2025-01-04'),
('jordan7', 'jordan7@email.com', '2025-01-05'),
('lina_g', 'lina_g@email.com', '2025-01-06'),
('zoejoy', 'zoejoy@email.com', '2025-01-07'),
('ryanbyte', 'ryanbyte@email.com', '2025-01-08'),
('chrisneo', 'chrisneo@email.com', '2025-01-09'),
('noahxp', 'noahxp@email.com', '2025-01-10');

/* Genre Data */
INSERT INTO Genres (genre_name) VALUES
('Action'),
('Adventure'),
('RPG'),
('Sports'),
('Racing'),
('Puzzle'),
('Shooter'),
('Horror'),
('Strategy'),
('Simulation');

/* Developer Data */
INSERT INTO Developers (developer_name) VALUES
('Rockstar Games'),
('Nintendo'),
('FromSoftware'),
('EA Sports'),
('Playground Games'),
('Enhance Games'),
('Infinity Ward'),
('Capcom'),
('Firaxis Games'),
('Maxis');

/* Publisher Data*/
INSERT INTO Publishers (publisher_name) VALUES
('Rockstar Games'),
('Nintendo'),
('Bandai Namco'),
('EA Sports'),
('Xbox Game Studios'),
('Enhance'),
('Activision'),
('Capcom'),
('2K Games'),
('Electronic Arts');

/* Platform data */
INSERT INTO Platforms (platform_name) VALUES
('PC'),
('PlayStation 5'),
('Xbox Series X'),
('Nintendo Switch'),
('Mobile'),
('Mac'),
('Steam Deck'),
('PlayStation 4'),
('Xbox One'),
('Cloud Gaming');

/* Game Data */
INSERT INTO Games (title, release_year, genre_id, developer_id, publisher_id, price) VALUES
('Grand Theft Auto V', 2013, 1, 1, 1, 29.99),
('The Legend of Zelda: Breath of the Wild', 2017, 2, 2, 2, 59.99),
('Elden Ring', 2022, 3, 3, 3, 59.99),
('FIFA 23', 2022, 4, 4, 4, 39.99),
('Forza Horizon 5', 2021, 5, 5, 5, 49.99),
('Tetris Effect', 2018, 6, 6, 6, 19.99),
('Call of Duty: Modern Warfare', 2019, 7, 7, 7, 59.99),
('Resident Evil Village', 2021, 8, 8, 8, 39.99),
('Civilization VI', 2016, 9, 9, 9, 29.99),
('The Sims 4', 2014, 10, 10, 10, 19.99);

/* Library Data */
INSERT INTO Library (user_id, game_id, platform_id, hours_played, date_added) VALUES
(1, 1, 1, 120, '2025-02-01'),  -- GTA V on PC
(2, 1, 2, 80, '2025-02-02'),   -- GTA V on PS5
(3, 2, 4, 60, '2025-02-03'),   -- Zelda on Switch
(4, 3, 1, 95, '2025-02-04'),   -- Elden Ring on PC
(5, 3, 2, 70, '2025-02-05'),   -- Elden Ring on PS5
(6, 4, 3, 40, '2025-02-06'),   -- FIFA on Xbox
(7, 5, 3, 55, '2025-02-07'),   -- Forza on Xbox
(8, 6, 1, 20, '2025-02-08'),   -- Tetris on PC
(9, 7, 2, 85, '2025-02-09'),   -- COD on PS5
(10, 8, 1, 45, '2025-02-10');  -- Resident Evil on PC

/* Review Data */
INSERT INTO Reviews (user_id, game_id, rating, review_text, review_date) VALUES
(1, 1, 9, 'Amazing open world and story.', '2025-03-01'),
(2, 2, 10, 'One of the best adventure games ever.', '2025-03-02'),
(3, 3, 9, 'Challenging but rewarding.', '2025-03-03'),
(4, 4, 7, 'Fun but repetitive at times.', '2025-03-04'),
(5, 5, 8, 'Great racing experience.', '2025-03-05'),
(6, 6, 7, 'Relaxing and creative.', '2025-03-06'),
(7, 7, 9, 'Fast-paced and exciting.', '2025-03-07'),
(8, 8, 8, 'Very immersive horror game.', '2025-03-08'),
(9, 9, 8, 'Deep strategy mechanics.', '2025-03-09'),
(10, 10, 9, 'Very addictive simulation.', '2025-03-10');

/* Friend Data */
INSERT INTO Friends (user_id, friend_user_id, status, date_added) VALUES
(1, 2, 'Accepted', '2025-02-01'),
(2, 3, 'Pending', '2025-02-02'),
(3, 4, 'Accepted', '2025-02-03'),
(4, 5, 'Accepted', '2025-02-04'),
(5, 6, 'Pending', '2025-02-05'),
(6, 7, 'Accepted', '2025-02-06'),
(7, 8, 'Accepted', '2025-02-07'),
(8, 9, 'Pending', '2025-02-08'),
(9, 10, 'Accepted', '2025-02-09'),
(10, 1, 'Accepted', '2025-02-10');

/* Achievement Data */
INSERT INTO Achievements (game_id, achievement_name) VALUES
(1, 'Three Man Army'),             -- GTA V
(2, 'Defeat Calamity Ganon'),      -- Zelda BOTW
(3, 'Elden Lord'),                 -- Elden Ring
(4, 'Teamwork Works'),             -- FIFA 23
(5, 'Welcome to Mexico'),          -- Forza Horizon 5
(6, 'Connected'),                  -- Tetris Effect
(7, 'Golden Path'),                -- COD Modern Warfare
(8, 'Survive the Attack'),         -- Resident Evil Village
(9, 'First Victory'),              -- Civilization VI
(10, 'Introvert');                 -- Sims 4

/* User Achievement Data */
INSERT INTO UserAchievements (user_id, achievement_id, date_unlocked) VALUES
(1, 1, '2025-03-11'),
(2, 2, '2025-03-12'),
(3, 3, '2025-03-13'),
(4, 4, '2025-03-14'),
(5, 5, '2025-03-15'),
(6, 6, '2025-03-16'),
(7, 7, '2025-03-17'),
(8, 8, '2025-03-18'),
(9, 9, '2025-03-19'),
(10, 10, '2025-03-20');

/* Wishlist Data */
INSERT INTO Wishlists (user_id, game_id, date_added) VALUES
(1, 2, '2025-04-01'),
(2, 3, '2025-04-02'),
(3, 4, '2025-04-03'),
(4, 5, '2025-04-04'),
(5, 6, '2025-04-05'),
(6, 7, '2025-04-06'),
(7, 8, '2025-04-07'),
(8, 9, '2025-04-08'),
(9, 10, '2025-04-09'),
(10, 1, '2025-04-10');

/* --------------KPIs-------------- */

/* Most Popular Games */
CREATE VIEW MostPopularGames AS
SELECT g.title, COUNT(l.user_id) AS player_count
FROM Library l
JOIN Games g ON l.game_id = g.game_id
GROUP BY g.title;

/* Total Hours Played per User */
CREATE VIEW TotalHoursPlayedPerUser AS
SELECT u.username, SUM(l.hours_played) AS total_hours
FROM Library l
JOIN Users u ON l.user_id = u.user_id
GROUP BY u.username;

/* Average Rating per Game
	Note: Only one review per game, so average = single rating.
*/
CREATE VIEW AverageRatingPerGame AS
SELECT g.title, AVG(r.rating) AS avg_rating
FROM Reviews r
JOIN Games g ON r.game_id = g.game_id
GROUP BY g.title;

/* Number of Friends per User */
CREATE VIEW NumberOfFriendsPerUser AS
SELECT u.username, COUNT(f.friend_user_id) AS total_friends
FROM Friends f
JOIN Users u ON f.user_id = u.user_id
GROUP BY u.username;

/* --------------Triggers-------------- */ 

/* Review ratings must be between 1 and 10 */
DELIMITER //

CREATE TRIGGER trg_check_rating
BEFORE INSERT ON Reviews
FOR EACH ROW
BEGIN
	IF NEW.rating < 1 OR NEW.rating > 10 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Rating must be between 1 and 10';
	END IF;
END//

DELIMITER ;

/* Hours played must not be negative */
DELIMITER //

CREATE TRIGGER trg_check_hours_played
BEFORE INSERT ON Library
FOR EACH ROW
BEGIN
	IF NEW.hours_played < 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hours played cannot be negative';
	END IF;
END//

DELIMITER ;

/* User cannot add themselves as a friend */
DELIMITER // 

CREATE TRIGGER trg_no_self_friend
BEFORE INSERT ON Friends
FOR EACH ROW
BEGIN
	IF NEW.user_id = NEW.friend_user_id THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A user cannot add themselves as a friend';
	END IF;
END//

DELIMITER ;

/* Prices of games cannot be negative */
DELIMITER //

CREATE TRIGGER trg_check_game_price
BEFORE INSERT ON Games
FOR EACH ROW
BEGIN
	IF NEW.price < 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Game price cannot be negative';
	END IF;
END//

DELIMITER ;

/* --------------Stored Procedure-------------- */
/* Shows all games owned by a specific user */
DELIMITER //

CREATE PROCEDURE GetUserLibrary(IN p_user_id INT)
BEGIN 
	SELECT u.username, g.title, p.platform_name, l.hours_played, l.date_added
		FROM Library l
        JOIN Users u ON l.user_id = u.user_id
        JOIN Games g ON l.game_id = g.game_id
        JOIN Platforms p ON l.platform_id = p.platform_id
        WHERE l.user_id = p_user_id;
END//

DELIMITER ;




