# 🎮 Video Game Social Hub Database (SQL)

## 📌 Overview
The Video Game Social Hub Database is a relational database system designed to simulate a gaming platform similar to Steam or Goodreads.  
It allows users to track games, write reviews, manage personal libraries, and interact socially with other users.

This project demonstrates database design, normalization, and data analysis using SQL.

---

## 🎯 Objectives
- Design a structured relational database
- Normalize data up to Third Normal Form (3NF)
- Implement relationships between entities
- Generate insights using SQL queries and KPIs
- Enforce data integrity through constraints and triggers

---

## 🧱 Database Structure

The database consists of **12 interconnected tables**:

### Core Tables
- Users
- Games
- Reviews
- Library
- Friends
- Wishlists

### Supporting Tables
- Genres
- Developers
- Publishers
- Platforms

### Progress Tracking Tables
- Achievements
- UserAchievements

---

## 🔗 Relationships
- Users interact with games through reviews, libraries, and wishlists
- Games are linked to genres, developers, and publishers
- Many-to-many relationships are handled through linking tables (e.g., Library, Friends)

---

## 🧠 Normalization (3NF)

The database follows **Third Normal Form (3NF)**:

### First Normal Form (1NF)
- Atomic values (no multi-valued attributes)
- Primary keys defined for all tables

### Second Normal Form (2NF)
- Tables focus on a single entity
- No partial dependencies

### Third Normal Form (3NF)
- Non-key attributes depend only on the primary key
- Related data is separated into different tables
- Eliminates redundancy and improves consistency

---

## 📊 Key Features

### 📈 KPI Views
The database includes 4 views to analyze performance:

- **MostPopularGames**
  - Counts how many users own each game
- **TotalHoursPlayedPerUser**
  - Measures user engagement
- **AverageRatingPerGame**
  - Evaluates game quality
- **NumberOfFriendsPerUser**
  - Tracks social interaction

These views use SQL operations such as:
- JOIN
- GROUP BY
- Aggregate functions (COUNT, SUM, AVG)

---

### ⚙️ Triggers (Data Integrity)

Four triggers were implemented to enforce business rules:

- Prevent ratings outside the range of 1–10
- Prevent negative hours played
- Prevent users from adding themselves as friends
- Prevent negative game prices

All triggers are **BEFORE INSERT triggers**, ensuring invalid data is blocked before being stored.

---

### 🧾 Stored Procedure

**GetUserLibrary(user_id)**

This stored procedure:
- Accepts a user ID as input
- Returns:
  - Username
  - Game title
  - Platform
  - Hours played
  - Date added

Purpose:
- Simplifies complex queries
- Improves reusability and efficiency

Example usage:
```sql
CALL GetUserLibrary(1);
