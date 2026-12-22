<!-- Animated Wave Header -->
<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f172a,50:1d4ed8,100:06b6d4&height=210&section=header&text=Student%20Performance%20%26%20Attendance%20Tracker&fontSize=28&fontColor=ffffff&fontAlignY=38&desc=Relational%20MySQL%20Database%20%26%20Analytics%20Engine&descAlignY=60&descSize=16&animation=fadeIn" alt="Project Header Banner" width="100%" />
</p>

<!-- Animated Typing Tagline -->
<p align="center">
  <a href="https://git.io/typing-svg">
    <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=19&pause=1000&color=0EA5E9&center=true&vCenter=true&width=760&lines=Manage+Students%2C+Faculty%2C+Courses+%26+Enrollments;Track+Daily+Attendance+%26+Detect+Defaulters+(%3C+75%25);Analyze+Performance+with+Joins%2C+Subqueries+%26+Window+Functions;Automated+CASE+Grading+%E2%80%A2+7+Normalized+Tables+%E2%80%A2+12+SQL+Tasks" alt="Typing Animation" />
  </a>
</p>

<!-- Status Badges -->
<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8.0+" />
  <img src="https://img.shields.io/badge/SQL_Tasks-12%20%2F%2012%20Completed-10B981?style=for-the-badge&logo=checkmarx&logoColor=white" alt="12 SQL Tasks" />
  <img src="https://img.shields.io/badge/Tables-7%20Normalized-6366F1?style=for-the-badge&logo=databricks&logoColor=white" alt="7 Normalized Tables" />
  <img src="https://img.shields.io/badge/Level-Full%20SQL%20Analytics-F59E0B?style=for-the-badge&logo=googlesheets&logoColor=white" alt="Analytics Ready" />
</p>

<!-- Animated Divider -->
<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&color=0:06b6d4,50:1d4ed8,100:0f172a&height=3" width="100%" alt="divider" />
</p>

## 📌 Project Title

**Student Performance & Attendance Tracker (MySQL)**

---

## 📖 Project Description

The **Student Performance & Attendance Tracker** is a structured, relational **MySQL** database system designed for educational institutions to centralize academic operations and turn raw classroom records into actionable insights.

Instead of tracking students on scattered spreadsheets, this database links **Departments**, **Students**, **Faculty**, **Courses**, **Enrollments**, **Attendance**, and **Grades** with strict integrity rules (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, and `CHECK` constraints) and powers **12 progressive SQL analytics tasks** — from basic CRUD to **Window Functions** and **CASE-based classification**.

```mermaid
flowchart LR
    A["Core Entities<br/>(Departments, Faculty, Students)"] --> B["Academic Links<br/>(Courses, Enrollments)"]
    B --> C["Daily Tracking<br/>(Attendance, Grades)"]
    C --> D["SQL Analytics Engine<br/>(Joins • Subqueries • Window Functions • CASE)"]
    D --> E["Actionable Reports<br/>(Top Scorers • Defaulters • Trends)"]
```

---

## ✨ Key Features

| Module | What It Does |
| :--- | :--- |
| 🛠️ **CRUD Operations** | Add new students, faculty, courses, and enrollments; update student contact info; remove dropped-out records safely with FK order. |
| 🎯 **Smart Filtering (`WHERE`, `HAVING`, `LIMIT`)** | Filter by department, retrieve the **top 10 scorers**, and flag students with attendance **below 75%**. |
| ⚡ **Logical Risk Detection (`AND`, `OR`, `NOT`)** | Identify high-risk students (**< 50% attendance AND failing**), recognize **top performers (> 90 or 100% attendance)**, and find **unassigned faculty**. |
| 📊 **Aggregations & Grouping** | Calculate department-wise headcounts, average marks per course, highest/lowest scores, and overall average attendance %. |
| 🔗 **Relational Integrity & Joins** | Enforce unique course enrollment via `UNIQUE(student_id, course_id)` and run `INNER`, `LEFT`, `RIGHT`, and simulated `FULL OUTER JOIN` queries. |
| 🧠 **Subqueries** | Surface students scoring above average, courses led by faculty with **5+ years experience**, and students with **10+ absences**. |
| 📅 **Date & Time Intelligence** | Extract monthly attendance trends, compute years since admission (`TIMESTAMPDIFF`), and format dates as `DD-MM-YYYY`. |
| 🧹 **String Normalization** | Clean messy data in place using `UPPER()`, `TRIM()`, and `NULL` email handling (`Email Not Provided`). |
| 🏆 **Window Function Analytics** | Rank students overall with `RANK()`, calculate **cumulative attendance %** per course, and track **monthly running enrollment totals**. |
| 🏷️ **Automated `CASE` Classification** | Tag marks as **Excellent / Good / Needs Improvement** and attendance as **Regular / Irregular / Defaulter**. |

---

## 🗄️ Database Schema (ER Diagram)

```mermaid
erDiagram
    Departments ||--o{ Students : "enrolls"
    Departments ||--o{ Faculty : "employs"
    Faculty ||--o{ Courses : "teaches"
    Students ||--o{ Enrollments : "registers"
    Courses ||--o{ Enrollments : "includes"
    Students ||--o{ Attendance : "logs"
    Courses ||--o{ Attendance : "tracks"
    Students ||--o{ Grades : "earns"
    Courses ||--o{ Grades : "evaluates"

    Departments {
        int department_id PK
        varchar department_name
    }
    Students {
        int student_id PK
        varchar name
        date dob
        varchar gender
        varchar email
        varchar phone_number
        varchar address
        date admission_date
        int department_id FK
    }
    Faculty {
        int faculty_id PK
        varchar name
        varchar email
        varchar phone_number
        int experience_years
        int department_id FK
    }
    Courses {
        int course_id PK
        varchar course_name
        int faculty_id FK
    }
    Enrollments {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
    }
    Attendance {
        int attendance_id PK
        int student_id FK
        int course_id FK
        date attendance_date
        varchar status
    }
    Grades {
        int grade_id PK
        int student_id FK
        int course_id FK
        int marks_obtained
        varchar grade
    }
```

### 📋 Tables & Constraints Overview

| # | Table | Primary Key | Constraints & Foreign Keys |
| :-: | :--- | :--- | :--- |
| 1 | `Departments` | `department_id` | Stores academic departments |
| 2 | `Students` | `student_id` | `department_id` → `Departments(department_id)` |
| 3 | `Faculty` | `faculty_id` | `department_id` → `Departments(department_id)`; includes `experience_years` |
| 4 | `Courses` | `course_id` | `faculty_id` → `Faculty(faculty_id)` (nullable for unassigned courses) |
| 5 | `Enrollments` | `enrollment_id` | `AUTO_INCREMENT`, `UNIQUE(student_id, course_id)`, FKs to `Students` & `Courses` |
| 6 | `Attendance` | `attendance_id` | `AUTO_INCREMENT`, `CHECK(status IN ('Present', 'Absent', 'Late'))`, FKs to `Students` & `Courses` |
| 7 | `Grades` | `grade_id` | `AUTO_INCREMENT`, FKs to `Students` & `Courses` |

<details>
<summary><b>🔍 Click to Expand All 12 SQL Tasks Covered</b></summary>
<br />

| Task | Topic | Highlights |
| :-: | :--- | :--- |
| **01** | CRUD Operations | `INSERT` student/faculty/course/enrollment, `UPDATE` contact info, `DELETE` dropout |
| **02** | SQL Clauses | `WHERE` (CS dept), `LIMIT 10` (top scorers), `HAVING` (attendance < 75%) |
| **03** | SQL Operators | `AND` (< 50% & failing), `OR` (> 90 or 100% attendance), `NOT IN` (unassigned faculty) |
| **04** | Sorting & Grouping | `ORDER BY TRIM(name)`, `GROUP BY` department counts & course averages |
| **05** | Aggregate Functions | `SUM`, `AVG`, `MAX`, `MIN`, `COUNT` across attendance, marks & departments |
| **06** | Keys & Relationships | `UNIQUE(student_id, course_id)` + Faculty-Course `FOREIGN KEY` join |
| **07** | Joins | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN` (`UNION` simulation) |
| **08** | Subqueries | Above-average marks, 5+ yr experience faculty courses, > 10 missed classes |
| **09** | Date & Time | `MONTH()`, `TIMESTAMPDIFF(YEAR, ...)`, `DATE_FORMAT(..., '%d-%m-%Y')` |
| **10** | String Functions | `UPDATE` with `UPPER()`, `TRIM()`, and replacing `NULL` email |
| **11** | Window Functions | `RANK() OVER`, cumulative attendance %, running enrollment total |
| **12** | `CASE` Expressions | Performance tiers (`Excellent`/`Good`/`Needs Improvement`) & attendance status |

</details>

---

## 🛠️ Technologies Used

<p align="left">
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL" />
  <img src="https://img.shields.io/badge/SQL-CC2927?style=flat-square&logo=sqlite&logoColor=white" alt="SQL" />
  <img src="https://img.shields.io/badge/MySQL_Workbench-00758F?style=flat-square&logo=mysql&logoColor=white" alt="MySQL Workbench" />
  <img src="https://img.shields.io/badge/Mermaid_Diagrams-FF3670?style=flat-square&logo=mermaid&logoColor=white" alt="Mermaid" />
  <img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" />
</p>

- **Database Engine:** MySQL 8.0+ *(required for Window Functions & `CHECK` constraints)*
- **Query Language:** Standard SQL + MySQL Date/String/Window functions
- **Client Tool:** MySQL Workbench / MySQL CLI
- **Documentation & Diagrams:** Markdown, Mermaid.js, Animated SVG Badges

---

## 🚀 How to Run / Installation

### Prerequisites
- Install **MySQL Server 8.0+** and **MySQL Workbench** (or MySQL CLI).

### Option 1: Using MySQL Workbench (Recommended)
1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   cd <your-repo-name>
   ```
2. Open **MySQL Workbench** and connect to your local MySQL server.
3. Go to **File → Open SQL Script...** and select **`student_tracker.sql`**.
4. Click the **⚡ Execute (lightning icon)** button to run the entire script, **or** select any individual query and press **`Ctrl + Enter`**.

### Option 2: Using MySQL Command Line (CLI)
```bash
mysql -u root -p < student_tracker.sql
```

> **Note:** Running `student_tracker.sql` automatically drops any existing `student_tracker` database, recreates all 7 tables, inserts minimal sample data, and executes all 12 SQL task queries.

---

## 📂 Project Structure

```text
Kunal_SQL/
├── output.txt
├── student_tracker.sql   
└── README.md             
```

---

## 💡 Sample Insights Generated

- **Top Performer:** `Aarav Shah` (`95` marks — **Excellent**, `100%` attendance — **Regular**)
- **Attendance Defaulter & At-Risk Student:** `Dev Patel` (`32` marks — **Needs Improvement**, `11` missed classes — **Defaulter**)
- **Unenrolled Student (`LEFT JOIN`):** `Meera Joshi`
- **Unassigned Course (`RIGHT JOIN`):** `Cloud Computing`
- **Unassigned Faculty (`NOT IN`):** `Prof. Karan Joshi`
- **Student Without Grades (`FULL OUTER JOIN`):** `Pooja Sharma` & `Meera Joshi`

---

## 👨‍💻 Author / Developer

<p align="center">
  <img src="https://img.shields.io/badge/Developer-Kunal%20Vaghela-1D4ED8?style=for-the-badge&logo=github&logoColor=white" alt="Developer Kunal Vaghela" />
</p>

<p align="center">
  Developed with 💻 & SQL by <b>Kunal Vaghela</b>
</p>

---

<!-- Animated Wave Footer -->
<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:06b6d4,50:1d4ed8,100:0f172a&height=120&section=footer" alt="Footer Wave Banner" width="100%" />
</p>
