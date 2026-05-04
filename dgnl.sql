DROP DATABASE dgnl;
CREATE DATABASE dgnl;
USE dgnl;

CREATE TABLE Teams (
	team_id varchar(5) primary key,
    team_name varchar(100) unique not null,
    stadium varchar(100) not null,
    coach varchar(100) not null,
    market_value decimal(15,2) not null check (market_value > 0),
    `status` varchar(20) not null default 'Active'
);

CREATE TABLE Players (
	player_id varchar(5) primary key,
    full_name varchar(100) not null,
    position varchar(50) not null,
    nationality varchar(50) not null,
    team_id varchar(5),
    salary decimal(15,2) not null,
    birth_year int not null,
    foreign key (team_id) references Teams (team_id)
);

CREATE TABLE Matches (
	match_id int primary key auto_increment,
    team_id varchar(5) not null,
    opponent_name varchar(100) not null,
    match_date datetime not null,
    ticket_sold int not null,
    foreign key (team_id) references Teams (team_id)
);

CREATE TABLE Statistics (
	stat_id int primary key auto_increment,
    match_id int,
    player_id varchar(5),
    goals int not null,
    assists int not null,
    foreign key (match_id) references Matches (match_id),
    foreign key (player_id) references Players (player_id)
);

INSERT INTO Teams (team_id, team_name, stadium, coach, market_value, `status`) VALUES 
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');

INSERT INTO Players (player_id, full_name, position, nationality, team_id, salary, birth_year) VALUES
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);

INSERT INTO Matches (match_id, team_id, opponent_name, match_date, ticket_sold) VALUES
(1, 'T01', 'Arsenal', '2025-11-10 20:00:00', 55000), 
(2, 'T03', 'Manchester United', '2025-11-12 18:30:00', 60000), 
(3, 'T05', 'Manchester City', '2025-11-15 22:00:00', 40000), 
(4, 'T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

INSERT INTO Statistics (stat_id, match_id, player_id, goals, assists) VALUES
(1, 1, 'P01', 2, 0),
(2, 1, 'P02', 1, 1), 
(3, 2, 'P03', 1, 0), 
(4, 3, 'P01', 1, 0),
(5, 3, 'P05', 0, 1);

-- Cập nhật coach của đội bóng 'T04' thành 'Ruud van Nistelrooy'.
UPDATE Teams
SET coach = 'Ruud van Nistelrooy'
WHERE team_id = 'T04';

SELECT * FROM Teams;

-- Tăng lương tuần (salary) thêm 10% cho tất cả cầu thủ có quốc tịch 'Anh'.
UPDATE Players
SET salary = salary * 1.10
WHERE nationality = 'Anh';

SELECT * FROM Players;

-- Xóa các thống kê (Statistics) của cầu thủ không ghi bàn và không kiến tạo (goals = 0 và assists = 0).
DELETE FROM Statistics
WHERE goals = 0 and assists = 0;

SELECT * FROM Statistics;

-- Cập nhật status của các đội bóng có giá trị đội hình dưới 900,000,000 thành 'Relegated'.
UPDATE Teams
SET `status` = 'Relegated'
WHERE market_value < 900000000;

SELECT* FROM Teams;

-- Cập nhật ticket_sold thành 0 cho các trận đấu diễn ra trong tháng 11/2025 mà số vé đang để trống (NULL). 
UPDATE Matches
SET ticket_sold = 0
WHERE ticket_sold IS NULL
AND match_date BETWEEN '2025-11-01' AND '2025-11-30';

SELECT * FROM Matches;

-- 1. Liệt kê các cầu thủ có mức lương tuần từ 200,000 đến 400,000 Euro.
SELECT full_name, position, salary
FROM Players
WHERE salary BETWEEN 200000 AND 400000;

-- 2. Lấy full_name, position của cầu thủ có họ 'b' .
SELECT full_name, position
FROM Players
WHERE full_name LIKE '%b%';

-- 3. Hiển thị team_name, stadium, sắp xếp theo market_value giảm dần.
SELECT team_name, stadium, market_value
FROM Teams
ORDER BY market_value DESC;

-- 4. Lấy ra 3 cầu thủ trẻ nhất (dựa trên birth_year).
SELECT full_name, birth_year
FROM Players
ORDER BY birth_year DESC
LIMIT 3;

-- 5. Hiển thị danh sách các trận đấu diễn ra trong tháng 11/2025.
SELECT match_id, team_id, opponent_name, match_date, ticket_sold
FROM Matches
WHERE match_date BETWEEN '2025-11-01' AND '2025-11-30';

-- 6. Tìm đội bóng có tên bắt đầu bằng 'Man' hoặc kết thúc bằng 'City'.
SELECT team_name
FROM Teams
WHERE team_name LIKE 'Man%' or team_name LIKE '%City';

-- 7. Lấy thông tin cầu thủ có số bàn thắng trong một trận đấu từ 1 đến 3 bàn.
SELECT s.player_id, p.full_name, s.match_id, s.goals
FROM Statistics s
JOIN Players p ON s.player_id = p.player_id
WHERE s.goals BETWEEN 1 AND 3;

-- 8. Sắp xếp danh sách đội bóng theo tên sân vận động (stadium) từ A-Z..
SELECT team_name, stadium
FROM Teams
ORDER BY stadium ASC;

-- 1. Hiển thị match_id, full_name (cầu thủ), goals, match_date của các cầu thủ thuộc quốc tịch 'Na Uy'.
SELECT s.match_id, p.full_name, s.goals, m.match_date
FROM Statistics s
JOIN Players p ON s.player_id = p.player_id
JOIN Matches m ON s.match_id = m.match_id
WHERE p.nationality = 'Na Uy';

-- 2. Thống kê mỗi quốc tịch (nationality) hiện có bao nhiêu cầu thủ trong giải đấu.
SELECT nationality, count(*) player_count
FROM Players
GROUP BY nationality;

-- 3. Liệt kê tên đội bóng và tổng số trận đấu mà họ đã tham gia với tư cách là đội chủ nhà (hiển thị cả đội chưa đá trận chủ nhà nào).
SELECT t.team_name, COUNT(m.match_id) home_matches
FROM Teams t
LEFT JOIN Matches m ON t.team_id = m.team_id
GROUP BY t.team_name;

-- 4. Tìm các cầu thủ chưa từng ghi bàn hoặc kiến tạo trong bất kỳ trận đấu nào.

-- 5. Tính tổng số tiền lương tuần mà mỗi đội bóng phải chi trả (dựa trên danh sách cầu thủ hiện có).
SELECT t.team_name, SUM(p.salary) total_salary
FROM Teams t
LEFT JOIN Players p ON t.team_id = p.team_id
GROUP BY t.team_name;

-- 6. Hiển thị tên các cầu thủ đã từng ghi bàn trong từ 2 trận đấu khác nhau trở lên.

-- 7. Tìm cầu thủ có mức lương tuần cao nhất giải đấu.
SELECT *
FROM Players
WHERE salary = (SELECT MAX(salary) FROM Players);

-- 8. Liệt kê thông tin các trận đấu có sự tham gia của đội 'Manchester City' và có số vé bán ra trên 50,000.  
SELECT *
FROM Matches m
JOIN Teams t ON m.team_id = t.team_id
WHERE t.team_name = 'Manchester City' AND m.ticket_sold > 50000;