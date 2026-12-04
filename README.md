# CSC584 Individual Assignment 2 – Student Profile Management System

- **Student Name:** Alif Imran Bin Thaffawi
- **Student ID:** 2025164661
- **Course:** CSC584 – Enterprise Programming

## Project Description
A web-based Student Profile Management System developed using the **MVC (Model-View-Controller)** architecture in NetBeans IDE 8.2 with Java Servlets, JavaBeans, JSP, JDBC, and Apache Derby (Java DB).

## Implemented Features
- **Create Profile:** Register new student profiles via HTML/JSP forms and store them in `StudentProfilesDB`.
- **View All Profiles:** Display all stored student records in a structured table layout.
- **Search Profile (Option A):** Search student records dynamically by Student ID or Student Name.
- **Edit Profile (Option B):** Update existing student profile details while locking the primary key (`studentID`).
- **Delete Profile (Option C):** Remove individual student records from the database with confirmation.

## Database Setup Note
The Apache Derby database is not generated automatically when downloading or cloning this repository. Before running the application:
1. Start **Java DB (Apache Derby)** in NetBeans (**Services** → **Databases** → **Java DB** → **Start Server**).
2. Create a database named **`StudentProfilesDB`** with username **`app`** and password **`app`** (`jdbc:derby://localhost:1527/StudentProfilesDB`).
3. Open **`database.sql`** in NetBeans, connect to **`StudentProfilesDB`**, and execute the script to create the `Profile` table.

<h3>Register Student Profile</h3>
<img src="screenshot/Register Student Profile.png" alt="Register Student Profile" width="700" />

<h3>Profile Confirmation</h3>
<img src="screenshot/Profile Confirmation.png" alt="Profile Confirmation" width="700" />

<h3>All Student Profiles</h3>
<img src="screenshot/All Student Profiles.png" alt="All Student Profiles" width="700" />

<h3>Search Feature</h3>
<img src="screenshot/Search Feature.png" alt="Search Feature" width="700" />

<h3>Edit Features</h3>
<img src="screenshot/Edit Features.png" alt="Edit Features" width="700" />

<h3>Delete Features</h3>
<img src="screenshot/Delete Features.png" alt="Delete Features" width="700" />
