<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.MentorProgram" %>
<%@ page import = "Entities.MentorshipRequest" %>
<%@ page import = "DAO.MentorDao" %>
<%@ page import = "DAO.MentorshipDao" %>
<%@ page import = "java.util.ArrayList" %>
<%@ page import = "Helper.ConnectionProvider" %>

<%
	Users user = (Users)session.getAttribute("currentUser");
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
    <title>Mentorship | GradLink</title>
    <link rel="icon" href="img/Logo.png" type="image/x-icon">
    <link href='https://fonts.googleapis.com/css?family=Montserrat' rel='stylesheet'>
    <link rel="stylesheet" href="https://use.typekit.net/oov2wcw.css">
    <link rel="stylesheet" href="css/alumni-home.css">
</head>

<body>
		
    <div class="container">
        <!-- Sidebar Navigation -->
        <div class="left-container">
            <div class="nav-side">
                <img src="img/Logo.png" alt="" width="80%" style="border-radius: 20px;"><br><br>
                <div class="nav-menu">
                    <%
                        String homePage = user.getUser_type().equals("alumni") ? "AlumniHome.jsp" : "StudentHome.jsp";
                        String profilePage = user.getUser_type().equals("alumni") ? "AlumniProfilePage.jsp" : "StudentProfilePage.jsp";
                        
                        if(user.getUser_type().equals("alumni")) {
                    %>
                    <span class="menu-item" onclick="window.location.href='AlumniHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Host Event</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Post Job</span>
                    <span class="menu-item" onclick="showSection('mentorship')">Post Mentorship Program</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">MyStory</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Events</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Jobs</span>
                    <span class="menu-item" onclick="showSection('mentorship')">Mentorship</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">Stories</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        }
                    %>
                </div>
                <div class="profile">
                    <img src="img/user.png" style="height: 5vh;" alt="">
                    <span><a href="<%=profilePage %>">My Account</a></span>
                </div>
            </div>
        </div>

        <div class="right-container">
            <div class="nav-up div-border">
                <lable class="username">Welcome, <%=user.getUsername() %></lable><br>
                <div class="logout">
                    <img src="img/out.png" style="height: 4vh;" alt="">
                    <form action="LogOut" method="post">
                        <button class="card-btn" type="submit">Logout</button>
                    </form>
                </div>
            </div>
    
            <div class="main">
                <!-- Mentorship Section -->
                <section id="mentorship" class="section">
                    <label class="title">Mentorship</label><br><br>
                    
                    <!-- Status Messages -->
                    <%
                        String status = request.getParameter("status");
                        String action = request.getParameter("action");
                        if ("success".equals(status) && action != null) {
                    %>
                    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 15px; border-radius: 5px; border: 1px solid #c3e6cb;">
                        Mentorship request <%= action %> successfully!
                    </div>
                    <%
                        } else if ("program_success".equals(status)) {
                    %>
                    <div style="background-color: #d4edda; color: #155724; padding: 10px; margin-bottom: 15px; border-radius: 5px; border: 1px solid #c3e6cb;">
                        Mentorship program posted successfully!
                    </div>
                    <%
                        } else if ("fail".equals(status) || "program_fail".equals(status)) {
                    %>
                    <div style="background-color: #f8d7da; color: #721c24; padding: 10px; margin-bottom: 15px; border-radius: 5px; border: 1px solid #f5c6cb;">
                        Operation failed. Please try again.
                    </div>
                    <%
                        }
                    %>
                    
                    <% if(user.getUser_type().equals("alumni")) { 
                    	MentorshipDao mentorshipDao = new MentorshipDao(ConnectionProvider.getConnection());
                    	ArrayList<MentorshipRequest> requests = mentorshipDao.getRequestsForAlumni(user.getUsername());
                    %>
                    <!-- Post Mentorship Program Section -->
                    <button class="card-btn" onclick="togglePostProgram()">Post Mentorship Program</button><br><br>
                    <form method="POST" action="PostMentorshipProgram" id="programForm" style="display: none;">
                        <input type="text" name="program_name" placeholder="Program Name" class="input" required><br><br>
                        <textarea name="description" placeholder="Program Description" rows="4" class="input" required></textarea><br><br>
                        <input type="hidden" name="mentor_name" value="<%= user.getUsername() %>">
                        <button class="card-btn" type="submit">Post Program</button>
                    </form><br>
                    
                    <div class="mentorship-info">
                        <label class="title">Mentorship Requests</label><br><br>
                        <% for(MentorshipRequest r : requests) { %>
                        <div class="card">
                            <span class="card-title">Request from <%= r.getStudent_username() %></span>
                            <p class="card-desc"><%= r.getMessage() %></p>
                            <p class="card-desc">Status: <%= r.getStatus() %></p>
                            <p class="card-desc">Requested on: <%= r.getRequested_date() %></p>
                            <% if("pending".equals(r.getStatus())) { %>
                            <form method="post" action="UpdateMentorshipRequest" style="display: inline;">
                                <input type="hidden" name="request_id" value="<%= r.getRequest_id() %>">
                                <input type="hidden" name="status" value="accepted">
                                <button class="card-btn" type="submit">Accept</button>
                            </form>
                            <form method="post" action="UpdateMentorshipRequest" style="display: inline;">
                                <input type="hidden" name="request_id" value="<%= r.getRequest_id() %>">
                                <input type="hidden" name="status" value="rejected">
                                <button class="card-btn" type="submit">Reject</button>
                            </form>
                            <% } %>
                        </div>
                        <% } %>
                        <% if(requests.isEmpty()) { %>
                        <p>No mentorship requests yet.</p>
                        <% } %>
                    </div>
                    <% } else { 
                    	MentorDao programDao = new MentorDao(ConnectionProvider.getConnection());
                    	ArrayList<MentorProgram> list = programDao.getAllPrograms();
                    %>
                    <div class="mentorship-info">
                        <% for(MentorProgram s : list) { %>
                        <div class="card">
                            <span class="card-title"><%=s.getProgram_name() %></span>
                            <span class="card-title">-by <%=s.getMentor_name() %></span>
                            <p class="card-desc"><%= s.getProgram_type() %></p>
                            <p class="card-desc">Location: <%= s.getProgram_location() %></p>
                            <form method="post" action="RequestMentorship" style="display: inline;">
                                <input type="hidden" name="alumni_username" value="<%= s.getMentor_name() %>">
                                <input type="hidden" name="student_username" value="<%= user.getUsername() %>">
                                <textarea name="message" placeholder="Your message" rows="2" style="width: 100%; margin-bottom: 10px;" required></textarea>
                                <button class="card-btn" type="submit">Enroll now <img src="img/right-arrow.png" style="height: 5vh;"></button>
                            </form>
                        </div>
                        <% } %>
                    </div>
                    <% } %>
                </section>
            </div>
        </div>
    </div>

    <script>
        function togglePostProgram() {
            const form = document.getElementById("programForm");
            form.style.display = form.style.display === "none" ? "block" : "none";
        }
    </script>

</body>

</html>