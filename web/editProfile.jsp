<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="profile" class="com.profile.model.ProfileBean" scope="request" />
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Portal - Edit Profile</title>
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
            <h1>Update Student Profile</h1>
            <p>Modify the student details below and save your changes.</p>
        </div>

        <div class="panel">
            <form action="ProfileServlet" method="POST">
                <input type="hidden" name="action" value="update">

                <div class="form-grid">
                    <div class="form-group">
                        <label for="studentID">Student ID (Locked)</label>
                        <input type="text" id="studentID" name="studentID" value="<jsp:getProperty name='profile' property='studentID'/>" readonly>
                    </div>

                    <div class="form-group">
                        <label for="studentname">Full Name</label>
                        <input type="text" id="studentname" name="studentname" value="<jsp:getProperty name='profile' property='studentname'/>" required>
                    </div>

                    <div class="form-group">
                        <label for="programme">Academic Programme</label>
                        <input type="text" id="programme" name="programme" value="<jsp:getProperty name='profile' property='programme'/>" required>
                    </div>

                    <div class="form-group">
                        <label for="email">Student Email</label>
                        <input type="email" id="email" name="email" value="<jsp:getProperty name='profile' property='email'/>" required>
                    </div>

                    <div class="form-group full-width">
                        <label for="hobbies">Hobbies & Interests</label>
                        <input type="text" id="hobbies" name="hobbies" value="<jsp:getProperty name='profile' property='hobbies'/>">
                    </div>

                    <div class="form-group full-width">
                        <label for="introduction">About Student</label>
                        <textarea id="introduction" name="introduction"><jsp:getProperty name="profile" property="introduction"/></textarea>
                    </div>
                </div>

                <div style="margin-top: 22px;">
                    <button type="submit" class="btn">Save Changes</button>
                    <a href="ProfileServlet" class="btn btn-outline" style="margin-left: 8px;">Cancel</a>
                </div>
            </form>
        </div>
    </main>
</div>
</body>
</html>