<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Portal - Register Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="app-wrapper">
    <aside class="sidebar">
        <div class="logo">
            EduProfile
            <span>Student Directory System</span>
        </div>
        <nav>
            <a href="index.jsp" class="active">+ Register Student</a>
            <a href="ProfileServlet">Student Directory</a>
        </nav>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <h1>Register New Student</h1>
            <p>Fill in the student details below to save the record into the database.</p>
        </div>

        <div class="panel">
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert-error"><%= request.getAttribute("errorMessage") %></div>
            <% } %>

            <form action="ProfileServlet" method="POST">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="studentID">Student ID</label>
                        <input type="text" id="studentID" name="studentID" required placeholder="e.g., 2025124107">
                    </div>

                    <div class="form-group">
                        <label for="studentname">Full Name</label>
                        <input type="text" id="studentname" name="studentname" required placeholder="Enter full name">
                    </div>

                    <div class="form-group">
                        <label for="programme">Academic Programme</label>
                        <input type="text" id="programme" name="programme" required placeholder="e.g., CS240 - Information Technology">
                    </div>

                    <div class="form-group">
                        <label for="email">Student Email</label>
                        <input type="email" id="email" name="email" required placeholder="2025xxxxxx@student.uitm.edu.my">
                    </div>

                    <div class="form-group full-width">
                        <label for="hobbies">Hobbies & Interests</label>
                        <input type="text" id="hobbies" name="hobbies" placeholder="e.g., Coding, Photography, Futsal">
                    </div>

                    <div class="form-group full-width">
                        <label for="introduction">About Student</label>
                        <textarea id="introduction" name="introduction" placeholder="Write a short bio..."></textarea>
                    </div>
                </div>

                <div style="margin-top: 22px;">
                    <button type="submit" class="btn">Save Student Profile</button>
                </div>
            </form>
        </div>
    </main>
</div>
</body>
</html>