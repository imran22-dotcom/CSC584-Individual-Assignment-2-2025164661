<%@page import="java.util.List"%>
<%@page import="com.profile.model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Portal - Directory</title>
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
            <a href="ProfileServlet" class="active">Student Directory</a>
        </nav>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <h1>Student Directory</h1>
            <p>Browse, search, update, or remove registered student profiles.</p>
        </div>

        <% if (request.getAttribute("statusMessage") != null) { %>
            <div class="alert-success"><%= request.getAttribute("statusMessage") %></div>
        <% } %>

        <form action="ProfileServlet" method="GET" class="toolbar">
            <input type="text" name="keyword" placeholder="Search ID or student name..."
                   value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <button type="submit" class="btn">Search</button>
            <a href="ProfileServlet" class="btn btn-outline">Reset</a>
        </form>

        <div class="cards-grid">
            <%
                List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
                if (list != null && !list.isEmpty()) {
                    for (ProfileBean p : list) {
            %>
                <div class="profile-card">
                    <div>
                        <div class="card-top">
                            <h3 class="card-name"><%= p.getStudentname() %></h3>
                            <span class="badge-id"><%= p.getStudentID() %></span>
                        </div>
                        <div class="card-detail"><strong>Programme:</strong> <%= p.getProgramme() %></div>
                        <div class="card-detail"><strong>Email:</strong> <%= p.getEmail() %></div>
                        <div class="card-detail"><strong>Hobbies:</strong> <%= p.getHobbies() %></div>
                        <div class="card-intro">"<%= p.getIntroduction() %>"</div>
                    </div>

                    <div class="card-footer">
                        <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>" class="btn btn-sm">Edit</a>
                        <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>" class="btn btn-coral"
                           onclick="return confirm('Remove profile <%= p.getStudentID() %>?');">Delete</a>
                    </div>
                </div>
            <%
                    }
                } else {
            %>
                <div class="panel" style="grid-column: 1 / -1; text-align: center;">
                    No student profiles found matching your search.
                </div>
            <% } %>
        </div>
    </main>
</div>
</body>
</html>