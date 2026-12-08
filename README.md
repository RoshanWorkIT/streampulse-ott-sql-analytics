# 🎬 StreamPulse OTT — Viewer Engagement & Content Performance Analysis (MySQL)

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Data_Analytics-00758F?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

An end-to-end **SQL Data Analytics Case Study** for **StreamPulse**, an Over-The-Top (OTT) streaming platform. This project designs a normalized 5-table relational database (`streampulse_analytics`) and executes **25 basic-to-advanced MySQL queries** to drive subscriber retention, content ROI, and regional growth.

---

## 🎯 Business Problem & Objectives

To compete for viewer attention and monthly renewals, StreamPulse needed to turn raw playback logs, ratings, and watchlist data into actionable decisions across five core areas:
1. **Content Format ROI:** Identifying whether Series, Movies, or Documentaries drive the highest engagement and watch time.
2. **Regional & Plan Demand:** Measuring active streaming volume across countries and subscription tiers (Basic, Standard, Premium).
3. **Title Quality & Completion Rate:** Tracking audience ratings and the percentage of full runtime watched per title.
4. **Window-Shopper Churn Risk:** Detecting subscribers who save titles to their Watchlist but never press play.
5. **Device & Peak Activity:** Analyzing streaming behavior across Smart TV, Mobile, Laptop, and Tablet, plus peak days of the month.

---

## 🗄️ Database Architecture (`streampulse_analytics`)

The database is structured into **5 normalized relational tables** connected via Primary and Foreign Keys:
* `subscribers` — User demographics, country, and subscription tier (`Basic`, `Standard`, `Premium`)
* `content` — Catalog inventory (`Series`, `Movie`, `Documentary`), genre, release year, and runtime
* `watchhistory` — Playback sessions, timestamps, device types, and minutes watched
* `ratings` — User rating scores and qualitative review text
* `watchlist` — Saved titles indicating future viewing intent

---

## 🛠️ SQL Techniques Demonstrated (25 Queries)

* **Data Exploration & Filtering:** `WHERE`, `IN`, `NOT IN`, `BETWEEN`, `LIKE` (keyword sentiment mining), `CONCAT`
* **Aggregations & Ranking:** `GROUP BY`, `COUNT(DISTINCT ...)`, `SUM`, `AVG`, `ROUND`, `COALESCE`, `LIMIT`
* **Relational Joins:** Multi-table `INNER JOIN` and `LEFT JOIN` across 3–4 tables
* **Advanced Subqueries:** Exclusion subqueries (`NOT IN`), intersection filters, and **Correlated Subqueries** (`MAX(watch_date)`)
* **Time-Series & KPI Engineering:** `EXTRACT(DAY FROM ...)` for peak-day analysis and runtime completion percentage calculations

---

## 📊 Key Findings & Strategic Recommendations

| Focus Area | Key SQL Finding | Recommended Business Action |
| :--- | :--- | :--- |
| **Original Series Stickiness** | Multi-episode Sci-Fi & Thriller Series (*Cyber Shadow*, *Mumbai Noir*, *Quantum Heist*) lead platform engagement and watch time. | Allocate **60% of the 2027 content budget** to original series. |
| **Regional Growth** | **India** is the #1 market, accounting for **40% of subscribers** and leading total watch volume. | Launch localized annual **Mobile + Smart TV bundles** for India. |
| **Device Strategy** | **Smart TVs** power binge-watching, averaging **226.5 minutes per session** (vs. 138.3 min on Mobile). | Prioritize Smart TV UI speed and **4K HDR** streaming quality. |
| **Churn Detection** | Flagged *Kenji Sato* (Japan, Standard Plan) as a "Window Shopper" (2 Watchlist saves, 0 watch minutes). | Trigger automated **48-hour "Ready to watch?" push reminders**. |
| **Completion Rate & Peak Day** | *Inside AI Minds* and *Street Velocity* achieved **100% completion** (*Cyber Shadow*: 97.4%). **Day 18** is the peak streaming day (5 streams, 965 mins). | Invest in short tech documentaries and schedule new episode drops around **Day 18**. |

---

## 📂 Repository Contents

* `StreamPulse_OTT_SQL_Case_Study.pptx` — Full 32-slide executive presentation with MySQL Workbench code and output grids.
* `streampulse_analytics.sql` — Complete database schema, sample data inserts, and all 25 analytical queries.

---

## 👨‍💻 Author

**Roshan Parmar** — Data Science & Analytics with AI  
📧 [roshanparmar.work@gmail.com](mailto:roshanparmar.work@gmail.com) | 🔗 [GitHub: RoshanWorkIT](https://github.com/RoshanWorkIT)
