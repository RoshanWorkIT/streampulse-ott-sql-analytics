CREATE DATABASE streampulse_analytics;
USE streampulse_analytics;

-- 1. Subscribers Table
CREATE TABLE Subscribers (
    subscriber_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(15) NOT NULL,
    country VARCHAR(50) NOT NULL,
    plan_type VARCHAR(20) NOT NULL, -- 'Basic', 'Standard', 'Premium'
    signup_date DATE NOT NULL
);

-- 2. Content Table
CREATE TABLE Content (
    content_id INT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    content_type VARCHAR(30) NOT NULL, -- 'Series', 'Movie', 'Documentary'
    genre VARCHAR(50) NOT NULL,
    release_year INT NOT NULL,
    duration_minutes INT NOT NULL,
    language VARCHAR(30) NOT NULL
);

-- 3. WatchHistory Table
CREATE TABLE WatchHistory (
    watch_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    content_id INT NOT NULL,
    watch_date DATETIME NOT NULL,
    minutes_watched INT NOT NULL,
    device_type VARCHAR(30) NOT NULL, -- 'Smart TV', 'Mobile', 'Laptop', 'Tablet'
    FOREIGN KEY (subscriber_id) REFERENCES Subscribers(subscriber_id),
    FOREIGN KEY (content_id) REFERENCES Content(content_id)
);

-- 4. Ratings Table
CREATE TABLE Ratings (
    rating_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    content_id INT NOT NULL,
    rating_score DECIMAL(2, 1) NOT NULL,
    review_text VARCHAR(255) NOT NULL,
    rating_date DATETIME NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES Subscribers(subscriber_id),
    FOREIGN KEY (content_id) REFERENCES Content(content_id)
);

-- 5. Watchlist Table
CREATE TABLE Watchlist (
    watchlist_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    content_id INT NOT NULL,
    added_date DATETIME NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES Subscribers(subscriber_id),
    FOREIGN KEY (content_id) REFERENCES Content(content_id)
);

-- Insert Subscribers (15 Users)
INSERT INTO Subscribers VALUES
(1, 'Aarav Patel', 24, 'Male', 'India', 'Premium', '2026-01-10'),
(2, 'Diya Sharma', 29, 'Female', 'India', 'Standard', '2026-01-18'),
(3, 'Kabir Mehta', 22, 'Male', 'India', 'Premium', '2026-02-05'),
(4, 'Ananya Nair', 31, 'Female', 'India', 'Basic', '2026-02-14'),
(5, 'Vihaan Joshi', 27, 'Male', 'India', 'Premium', '2026-03-01'),
(6, 'Meera Desai', 26, 'Female', 'India', 'Standard', '2026-03-20'),
(7, 'Liam Brooks', 34, 'Male', 'USA', 'Premium', '2026-04-02'),
(8, 'Sophia Clark', 28, 'Female', 'USA', 'Standard', '2026-04-15'),
(9, 'Noah Turner', 23, 'Male', 'USA', 'Basic', '2026-05-03'),
(10, 'Oliver Grant', 36, 'Male', 'UK', 'Premium', '2026-05-19'),
(11, 'Amelia Scott', 25, 'Female', 'UK', 'Standard', '2026-06-08'),
(12, 'Lucas Martin', 30, 'Male', 'Canada', 'Premium', '2026-06-25'),
(13, 'Chloe Roy', 21, 'Female', 'Canada', 'Basic', '2026-07-11'),
(14, 'Zaid Al-Mansoor', 33, 'Male', 'UAE', 'Premium', '2026-08-04'),
(15, 'Kenji Sato', 29, 'Male', 'Japan', 'Standard', '2026-08-22');

-- Insert Content Catalog (12 Titles)
INSERT INTO Content VALUES
(101, 'Cyber Shadow', 'Series', 'Sci-Fi', 2026, 240, 'English'),
(102, 'Mumbai Noir', 'Series', 'Thriller', 2026, 300, 'Hindi'),
(103, 'Code Red Protocol', 'Series', 'Action', 2025, 210, 'English'),
(104, 'The Startup Hustle', 'Series', 'Drama', 2026, 180, 'Hindi'),
(105, 'Quantum Heist', 'Series', 'Thriller', 2026, 260, 'English'),
(106, 'Midnight Express', 'Movie', 'Thriller', 2025, 130, 'Hindi'),
(107, 'Solaris Drift', 'Movie', 'Sci-Fi', 2026, 145, 'English'),
(108, 'Golden Horizon', 'Movie', 'Drama', 2024, 120, 'English'),
(109, 'Street Velocity', 'Movie', 'Action', 2026, 115, 'Hindi'),
(110, 'Inside AI Minds', 'Documentary', 'Technology', 2026, 90, 'English'),
(111, 'Wild Himalayas', 'Documentary', 'Nature', 2025, 75, 'Hindi'),
(112, 'Ocean Depths 4K', 'Documentary', 'Nature', 2026, 85, 'English');

-- Insert WatchHistory (22 Viewing Sessions)
INSERT INTO WatchHistory VALUES
(1001, 1, 101, '2026-10-01 20:15:00', 220, 'Smart TV'),
(1002, 1, 102, '2026-10-05 21:00:00', 290, 'Smart TV'),
(1003, 1, 110, '2026-10-12 19:30:00', 90, 'Laptop'),
(1004, 2, 102, '2026-10-03 22:00:00', 270, 'Mobile'),
(1005, 2, 106, '2026-10-18 20:45:00', 130, 'Mobile'),
(1006, 3, 101, '2026-10-08 23:10:00', 240, 'Laptop'),
(1007, 3, 105, '2026-10-18 21:30:00', 250, 'Smart TV'),
(1008, 4, 104, '2026-10-09 18:20:00', 150, 'Mobile'),
(1009, 5, 102, '2026-10-11 20:00:00', 300, 'Smart TV'),
(1010, 5, 109, '2026-10-18 19:00:00', 115, 'Mobile'),
(1011, 6, 104, '2026-10-14 21:15:00', 180, 'Tablet'),
(1012, 7, 101, '2026-10-04 19:45:00', 240, 'Smart TV'),
(1013, 7, 107, '2026-10-16 22:00:00', 145, 'Smart TV'),
(1014, 8, 105, '2026-10-18 20:00:00', 210, 'Laptop'),
(1015, 9, 108, '2026-10-19 17:30:00', 95, 'Mobile'),
(1016, 10, 103, '2026-10-10 21:00:00', 200, 'Smart TV'),
(1017, 10, 110, '2026-10-20 18:45:00', 90, 'Laptop'),
(1018, 11, 107, '2026-10-15 20:30:00', 135, 'Tablet'),
(1019, 12, 101, '2026-10-13 22:15:00', 235, 'Smart TV'),
(1020, 13, 112, '2026-10-21 16:00:00', 70, 'Mobile'),
(1021, 14, 105, '2026-10-18 23:00:00', 260, 'Smart TV'),
(1022, 14, 106, '2026-10-22 21:10:00', 125, 'Smart TV');

-- Insert Ratings & Reviews (16 Records)
INSERT INTO Ratings VALUES
(2001, 1, 101, 4.9, 'Mind-blowing sci-fi world building!', '2026-10-02 10:00:00'),
(2002, 1, 102, 4.8, 'Best crime thriller series this year.', '2026-10-06 09:30:00'),
(2003, 1, 110, 4.7, 'Very insightful AI documentary.', '2026-10-13 11:00:00'),
(2004, 2, 102, 4.6, 'Gripping thriller with sharp twists.', '2026-10-04 12:15:00'),
(2005, 2, 106, 4.5, 'Fast-paced thriller movie.', '2026-10-19 08:45:00'),
(2006, 3, 101, 5.0, 'Watched the entire season in two nights.', '2026-10-09 14:20:00'),
(2007, 3, 105, 4.7, 'Smart heist plot and great acting.', '2026-10-19 10:30:00'),
(2008, 5, 102, 4.9, 'Masterpiece direction and music.', '2026-10-12 13:00:00'),
(2009, 6, 104, 4.3, 'Relatable founder story.', '2026-10-15 09:10:00'),
(2010, 7, 101, 4.8, 'Top-tier visual effects.', '2026-10-05 15:00:00'),
(2011, 7, 107, 4.4, 'Solid space survival film.', '2026-10-17 16:40:00'),
(2012, 8, 105, 4.6, 'Kept me hooked till the finale.', '2026-10-19 11:50:00'),
(2013, 10, 103, 4.2, 'Strong action sequences.', '2026-10-11 10:00:00'),
(2014, 10, 110, 4.8, 'Must-watch for tech students.', '2026-10-21 09:20:00'),
(2015, 12, 101, 4.9, 'Easily my favorite series on the app.', '2026-10-14 14:00:00'),
(2016, 14, 105, 4.8, 'Brilliant pacing and soundtrack.', '2026-10-19 17:00:00');

-- Insert Watchlist Additions (14 Records)
INSERT INTO Watchlist VALUES
(3001, 1, 105, '2026-10-02 18:00:00'),
(3002, 2, 101, '2026-10-04 19:00:00'),
(3003, 3, 110, '2026-10-09 20:00:00'),
(3004, 4, 102, '2026-10-10 15:30:00'),
(3005, 5, 101, '2026-10-12 21:00:00'),
(3006, 6, 106, '2026-10-15 14:00:00'),
(3007, 7, 105, '2026-10-17 20:15:00'),
(3008, 8, 101, '2026-10-18 19:45:00'),
(3009, 9, 103, '2026-10-19 16:00:00'),
(3010, 10, 107, '2026-10-20 21:30:00'),
(3011, 11, 102, '2026-10-21 18:20:00'),
(3012, 12, 110, '2026-10-22 17:10:00'),
(3013, 15, 101, '2026-10-23 12:00:00'),
(3014, 15, 106, '2026-10-24 14:30:00');




-- Query 1: List all content titles with their type, genre, and release year
SELECT content_id, title, content_type, genre, release_year
FROM Content;

show tables;
-- Query 2: Show all reviews written by a specific subscriber (subscriber_id = 1)
SELECT content_id, rating_score, review_text, rating_date
FROM Ratings
WHERE subscriber_id = 1;

-- Query 3: Find all watch sessions completed before October 10, 2026
SELECT watch_id, subscriber_id, content_id, watch_date, minutes_watched
FROM WatchHistory
WHERE watch_date < '2026-10-10 00:00:00';

-- Query 4: Count total watch sessions per content title
SELECT content_id, COUNT(*) AS total_views
FROM WatchHistory
GROUP BY content_id
ORDER BY total_views DESC;

-- Query 5: Find the single most-watchlisted content ID
SELECT content_id, COUNT(*) AS watchlist_count
FROM Watchlist
GROUP BY content_id
ORDER BY watchlist_count DESC
LIMIT 1;

-- Query 6: Count how many subscribers are from each country
SELECT country, COUNT(*) AS total_subscribers
FROM Subscribers
GROUP BY country
ORDER BY total_subscribers DESC;

-- Query 7: Find all audience reviews containing the keyword 'thriller'
SELECT rating_id, content_id, rating_score, review_text
FROM Ratings
WHERE review_text LIKE '%thriller%';

-- Query 8: Find subscribers from India, USA, or UK
SELECT subscriber_id, full_name, country, plan_type
FROM Subscribers
WHERE country IN ('India', 'USA', 'UK');

-- Query 9: Find all watch sessions between October 15 and October 20, 2026
SELECT watch_id, subscriber_id, content_id, watch_date, device_type
FROM WatchHistory
WHERE watch_date BETWEEN '2026-10-15 00:00:00' AND '2026-10-20 23:59:59';

-- Query 10: Find subscribers who are NOT from India or USA
SELECT subscriber_id, full_name, country, plan_type
FROM Subscribers
WHERE country NOT IN ('India', 'USA');

-- Query 11: Find Premium subscribers from India older than 25
SELECT subscriber_id, full_name, age, country, plan_type
FROM Subscribers
WHERE country = 'India'
  AND plan_type = 'Premium'
  AND age > 25;
  
-- Query 12: Format subscriber display label combining name, country, and plan
SELECT subscriber_id, CONCAT(full_name, ' - ', country, ' (', plan_type, ')') AS subscriber_profile
FROM Subscribers;

-- Query 13: Display all watch sessions with subscriber name and content title
SELECT 
    WatchHistory.watch_id,
    Subscribers.full_name,
    Content.title,
    Content.content_type,
    WatchHistory.minutes_watched
FROM WatchHistory
INNER JOIN Subscribers 
    ON WatchHistory.subscriber_id = Subscribers.subscriber_id
INNER JOIN Content 
    ON WatchHistory.content_id = Content.content_id;
    
    
-- Query 14: Show all reviews along with the reviewer's name, country, and content title
SELECT 
    Subscribers.full_name AS reviewer_name,
    Subscribers.country,
    Content.title,
    Ratings.rating_score,
    Ratings.review_text
FROM Ratings
INNER JOIN Subscribers 
    ON Ratings.subscriber_id = Subscribers.subscriber_id
INNER JOIN Content 
    ON Ratings.content_id = Content.content_id
ORDER BY Ratings.rating_score DESC;

-- Query 15: Calculate total engagement score (Watch Sessions + Ratings + Watchlist Saves) per subscriber
SELECT 
    Subscribers.subscriber_id,
    Subscribers.full_name,
    Subscribers.plan_type,
    COALESCE(WatchTotals.watch_count, 0) 
        + COALESCE(RatingTotals.rating_count, 0) 
        + COALESCE(WatchlistTotals.watchlist_count, 0) AS total_engagement_actions
FROM Subscribers
LEFT JOIN (
    SELECT subscriber_id, COUNT(*) AS watch_count
    FROM WatchHistory
    GROUP BY subscriber_id
) AS WatchTotals 
    ON Subscribers.subscriber_id = WatchTotals.subscriber_id
LEFT JOIN (
    SELECT subscriber_id, COUNT(*) AS rating_count
    FROM Ratings
    GROUP BY subscriber_id
) AS RatingTotals 
    ON Subscribers.subscriber_id = RatingTotals.subscriber_id
LEFT JOIN (
    SELECT subscriber_id, COUNT(*) AS watchlist_count
    FROM Watchlist
    GROUP BY subscriber_id
) AS WatchlistTotals 
    ON Subscribers.subscriber_id = WatchlistTotals.subscriber_id
ORDER BY total_engagement_actions DESC;

-- Query 22: Country-Wise Total Watch Time & Average Rating
SELECT 
    Subscribers.country,
    COUNT(DISTINCT Subscribers.subscriber_id) AS active_viewers,
    SUM(WatchHistory.minutes_watched) AS total_minutes_watched,
    ROUND(AVG(Ratings.rating_score), 2) AS avg_rating_given
FROM Subscribers
INNER JOIN WatchHistory 
    ON Subscribers.subscriber_id = WatchHistory.subscriber_id
LEFT JOIN Ratings 
    ON Subscribers.subscriber_id = Ratings.subscriber_id 
    AND WatchHistory.content_id = Ratings.content_id
GROUP BY Subscribers.country
ORDER BY total_minutes_watched DESC;

-- Query 24: Detect "Window Shoppers" (Users who added to Watchlist but NEVER watched anything)
SELECT 
    Subscribers.subscriber_id,
    Subscribers.full_name,
    Subscribers.country,
    Subscribers.plan_type
FROM Subscribers
WHERE Subscribers.subscriber_id IN (
    SELECT DISTINCT subscriber_id FROM Watchlist
)
  AND Subscribers.subscriber_id NOT IN (
    SELECT DISTINCT subscriber_id FROM WatchHistory
);

-- Query 23: Find the most recent title watched by each active subscriber (Correlated Subquery)
SELECT 
    Subscribers.subscriber_id,
    Subscribers.full_name,
    Content.title AS latest_title_watched,
    WatchHistory.watch_date
FROM Subscribers
INNER JOIN WatchHistory 
    ON Subscribers.subscriber_id = WatchHistory.subscriber_id
INNER JOIN Content 
    ON WatchHistory.content_id = Content.content_id
WHERE WatchHistory.watch_date = (
    SELECT MAX(watch_date)
    FROM WatchHistory AS LatestWatch
    WHERE LatestWatch.subscriber_id = Subscribers.subscriber_id
)
ORDER BY WatchHistory.watch_date DESC;

-- Query 16: Analyze streaming device preference (total sessions and total minutes watched)
SELECT 
    device_type,
    COUNT(watch_id) AS total_sessions,
    SUM(minutes_watched) AS total_minutes_watched,
    ROUND(AVG(minutes_watched), 2) AS avg_minutes_per_session
FROM WatchHistory
GROUP BY device_type
ORDER BY total_minutes_watched DESC;

-- Query 17: Find subscribers who have never submitted a rating
SELECT subscriber_id, full_name, country, plan_type
FROM Subscribers
WHERE subscriber_id NOT IN (
    SELECT DISTINCT subscriber_id
    FROM Ratings
);

-- Query 18: Find titles that have been both watched AND saved to at least one Watchlist
SELECT content_id, title, content_type, genre
FROM Content
WHERE content_id IN (SELECT DISTINCT content_id FROM WatchHistory)
  AND content_id IN (SELECT DISTINCT content_id FROM Watchlist);
  
  -- Query 19: Identify the peak streaming day of the month
  SELECT 
    EXTRACT(DAY FROM watch_date) AS day_of_month,
    COUNT(watch_id) AS total_streams,
    SUM(minutes_watched) AS total_minutes
FROM WatchHistory
GROUP BY EXTRACT(DAY FROM watch_date)
ORDER BY total_streams DESC, total_minutes DESC;

-- Query 20: Content Type Performance (Series vs. Movie vs. Documentary)
SELECT 
    Content.content_type,
    COUNT(DISTINCT WatchHistory.watch_id) 
        + COUNT(DISTINCT Ratings.rating_id) 
        + COUNT(DISTINCT Watchlist.watchlist_id) AS engagement_score,
    COALESCE(SUM(WatchHistory.minutes_watched), 0) AS total_watch_minutes
FROM Content
LEFT JOIN WatchHistory 
    ON Content.content_id = WatchHistory.content_id
LEFT JOIN Ratings 
    ON Content.content_id = Ratings.content_id
LEFT JOIN Watchlist 
    ON Content.content_id = Watchlist.content_id
GROUP BY Content.content_type
ORDER BY engagement_score DESC;


-- Query 21: Top 5 Most Engaging Content Titles (Views + Ratings + Watchlist Saves)
SELECT 
    Content.title,
    Content.content_type,
    Content.genre,
    COUNT(DISTINCT WatchHistory.watch_id) 
        + COUNT(DISTINCT Ratings.rating_id) 
        + COUNT(DISTINCT Watchlist.watchlist_id) AS total_engagement
FROM Content
LEFT JOIN WatchHistory 
    ON Content.content_id = WatchHistory.content_id
LEFT JOIN Ratings 
    ON Content.content_id = Ratings.content_id
LEFT JOIN Watchlist 
    ON Content.content_id = Watchlist.content_id
GROUP BY Content.title, Content.content_type, Content.genre
ORDER BY total_engagement DESC
LIMIT 5;

-- Query 25: Content Completion Rate Analysis (Percentage of Full Runtime Watched)
SELECT 
    Content.title,
    Content.content_type,
    Content.duration_minutes,
    ROUND(AVG(WatchHistory.minutes_watched), 1) AS avg_minutes_watched,
    ROUND((AVG(WatchHistory.minutes_watched) / Content.duration_minutes) * 100, 1) AS avg_completion_rate_pct
FROM Content
INNER JOIN WatchHistory 
    ON Content.content_id = WatchHistory.content_id
GROUP BY Content.title, Content.content_type, Content.duration_minutes
ORDER BY avg_completion_rate_pct DESC;