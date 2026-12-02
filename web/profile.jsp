<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="profile" class="com.profile.model.ProfileBean" scope="request" />
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Portal - Profile Saved</title>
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
            <a href="index.jsp">+ Register Student</a>
            <a href="ProfileServlet">Student Directory</a>
        </nav>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <h1>Profile Confirmation</h1>
            <p>Review the submitted student record stored in the system.</p>
        </div>

        <div class="panel">
            <div class="alert-success">
                <%= request.getAttribute("message") != null ? request.getAttribute("message") : "Student record saved successfully!" %>
            </div>

            <div class="summary-grid">
                <div class="summary-label">Student ID</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="studentID" /></div>

                <div class="summary-label">Full Name</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="studentname" /></div>

                <div class="summary-label">Programme</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="programme" /></div>

                <div class="summary-label">Email Address</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="email" /></div>

                <div class="summary-label">Hobbies</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="hobbies" /></div>

                <div class="summary-label">Introduction</div>
                <div class="summary-value"><jsp:getProperty name="profile" property="introduction" /></div>
            </div>

            <a href="ProfileServlet" class="btn">Open Directory</a>
            <a href="index.jsp" class="btn btn-outline" style="margin-left: 8px;">Register Another</a>
        </div>
    </main>
</div>
</body>
</html>