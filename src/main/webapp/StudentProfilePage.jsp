<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.*" %>
<%@ page import="jakarta.servlet.http.*" %>
<%@ page import = "Entities.Student" %>
<%@ page import = "DAO.StudentDao" %>
<%@ page import = "Helper.ConnectionProvider" %>
<%	
	Student user = (Student)session.getAttribute("currentStudent");
	if(user == null) {
		response.sendRedirect("Login.jsp");
		return;
	}
	
	// Prevent caching to avoid back button issues
	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	response.setHeader("Pragma", "no-cache");
	response.setDateHeader("Expires", 0);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Student Profile</title>
    <link rel="icon" href="img/Logo.png" type="image/x-icon">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/student-profile.css">
</head>
<body>

	
    <div class="container">

        <div class="top-bar">
            <lable class="username">Welcome, <%=user.getStudent_username() %></lable><br>
        </div><br>
        
        <div class="profile-section">
            <div class="profile-card">
                <img src="img/user.png" alt="User Avatar" class="avatar">
                <h2><%=user.getStudent_name() %></h2>
                <p><%=user.getStudent_department() %></p>
                
                <div class="social-links">
                    <div><span>🌐 LinkedIn</span> <a href="#">LinkedIn</a></div>
                    <div><span>🐙 Github</span> <a href="#">Github</a></div>
                    <div><span>📸 Instagram</span> <a href="#">Instagram</a></div>
                </div>
            </div>

            <div class="info-section">
                <div class="info-card">
                    <div class="info">
                        <span class="info-title">Full Name</span>
                        <span class="info-value"><%=user.getStudent_name() %></span>
                    </div>
                    <div class="info">
                        <span class="info-title">Email</span>
                        <span class="info-value"><%=user.getStudent_email() %></span>
                    </div>
                    <div class="info">
                        <span class="info-title">Mobile</span>
                        <span class="info-value"><%=user.getStudent_mobile() %></span>
                    </div>
                    <div class="info">
                        <span class="info-title">Department</span>
                        <span class="info-value"><%=user.getStudent_department() %></span>

                    </div>
                    <div class="info">
                            <span class="info-title">Graduation Year</span>
                            <span class="info-value"><%=user.getStudent_graduation_year() %></span>
                    </div>
                </div>
                
                <!-- Status Messages -->
                <%
                    String status = request.getParameter("status");
                    if ("success".equals(status)) {
                %>
                <div class="success-message">
                    Profile updated successfully!
                </div>
                <%
                    } else if ("fail".equals(status)) {
                %>
                <div class="error-message">
                    Failed to update profile. Please try again.
                </div>
                <%
                    }
                %>
                
                <button class="card-btn" onclick="toggleEditProfile()">Edit Profile</button>
            </div>
        </div>

        <div id="editForm" style="display: none; margin-top: 20px;">
            <form method="POST" action="UpdateStudentProfile">
                <input type="hidden" name="username" value="<%=user.getStudent_username() %>">
                <div style="margin-bottom: 10px;">
                    <label>Full Name:</label>
                    <input type="text" name="name" value="<%=user.getStudent_name() %>" required style="width: 100%; padding: 5px;">
                </div>
                <div style="margin-bottom: 10px;">
                    <label>Email:</label>
                    <input type="email" name="email" value="<%=user.getStudent_email() %>" required style="width: 100%; padding: 5px;">
                </div>
                <div style="margin-bottom: 10px;">
                    <label>Mobile:</label>
                    <input type="text" name="mobile" value="<%=user.getStudent_mobile() %>" required style="width: 100%; padding: 5px;">
                </div>
                <div style="margin-bottom: 10px;">
                    <label>Department:</label>
                    <input type="text" name="department" value="<%=user.getStudent_department() %>" required style="width: 100%; padding: 5px;">
                </div>
                <div style="margin-bottom: 10px;">
                    <label>Graduation Year:</label>
                    <input type="number" name="graduation_year" value="<%=user.getStudent_graduation_year() %>" required style="width: 100%; padding: 5px;">
                </div>
                <button class="card-btn" type="submit">Update Profile</button>
                <button class="card-btn" type="button" onclick="toggleEditProfile()">Cancel</button>
            </form>
        </div>

    </div>

    <script>
        function toggleEditProfile() {
            const form = document.getElementById("editForm");
            form.style.display = form.style.display === "none" ? "block" : "none";
        }
    </script>
