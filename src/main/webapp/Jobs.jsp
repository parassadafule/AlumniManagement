<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.Job" %>
<%@ page import = "DAO.JobDao" %>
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
    <title>Job Board | GradLink</title>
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
                    <span class="menu-item" onclick="showSection('jobs')">Post Job</span>
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Post Mentorship Program</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">MyStory</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Events</span>
                    <span class="menu-item" onclick="showSection('jobs')">Jobs</span>
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Mentorship</span>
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
                <!-- Jobs Section -->
                <section id="jobs" class="section">
                    <label class="title">Career Opportunities</label><br><br>
                    
                    <!-- Status Messages -->
                    <%
                        String status = request.getParameter("status");
                        if ("success".equals(status)) {
                    %>
                    <div class="success-message">
                        Job posted successfully!
                    </div>
                    <%
                        } else if ("fail".equals(status)) {
                    %>
                    <div class="error-message">
                        Failed to post job. Please try again.
                    </div>
                    <%
                        }
                    %>
                    
                    <% if(user.getUser_type().equals("alumni")) { %>
                    <button class="card-btn" onclick="togglePostJob()">Post a Job</button><br><br>
                    <form method="POST" action="PostJob" id="jobForm" style="display: none;">
                        <input type="text" name="title" placeholder="Job Title" class="input" required><br><br>
                        <input type="text" name="company" placeholder="Company Name" class="input" required><br><br>
                        <textarea name="description" placeholder="Job Description" rows="4" class="input" required></textarea><br><br>
                        <input type="text" name="location" placeholder="Location" class="input" required><br><br>
                        <input type="url" name="apply_link" placeholder="Application Link" class="input" required><br><br>
                        <input type="hidden" name="posted_by_username" value="<%= user.getUsername() %>">
                        <input type="hidden" name="posted_date" value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                        <button class="card-btn" type="submit">Post Job</button>
                    </form><br>
                    <% } %>
                    <div class="jobs-container">
                        <%	JobDao jobDao = new JobDao(ConnectionProvider.getConnection()) ;
                		ArrayList<Job>list = jobDao.getAllJobs();
                		
                		for(Job j:list){
                	%>
                        <div class="card">
                            <span class="card-title"><%= j.getTitle() %> at <%= j.getCompany() %></span>
                            <p class="card-desc"><%= j.getDescription() %></p>
                            <p class="card-desc">Location: <%= j.getLocation() %></p>
                            <p class="card-desc">Posted by: <%= j.getPosted_by_username() %> on <%= j.getPosted_date() %></p>
                            <% if(!user.getUser_type().equals("alumni")) { %>
                            <a href="<%= j.getJob_apply_link() %>" target="_blank" class="card-btn">Apply <img src="img/right-arrow.png" style="height: 5vh;"></a>
                            <% } %>
                            <% if(user.getUser_type().equals("alumni") && user.getUsername().equals(j.getPosted_by_username())) { %>
                            <button class="card-btn" data-job-id="<%= j.getJob_id() %>" onclick="toggleEditJob(this)">Edit</button>
                            <form method="post" action="DeleteJob" style="display: inline;">
                                <input type="hidden" name="job_id" value="<%= j.getJob_id() %>">
                                <button class="card-btn" type="submit" onclick="return confirm('Are you sure you want to delete this job?')">Delete</button>
                            </form>
                            <% } %>
                        </div>
                        <% if(user.getUser_type().equals("alumni") && user.getUsername().equals(j.getPosted_by_username())) { %>
                        <form method="POST" action="UpdateJob" id="editJobForm<%= j.getJob_id() %>" style="display: none; margin-top: 10px;">
                            <input type="hidden" name="job_id" value="<%= j.getJob_id() %>">
                            <input type="text" name="title" placeholder="Job Title" class="input" value="<%= j.getTitle() %>" required><br><br>
                            <input type="text" name="company" placeholder="Company Name" class="input" value="<%= j.getCompany() %>" required><br><br>
                            <textarea name="description" placeholder="Job Description" rows="4" class="input" required><%= j.getDescription() %></textarea><br><br>
                            <input type="text" name="location" placeholder="Location" class="input" value="<%= j.getLocation() %>" required><br><br>
                            <input type="url" name="apply_link" placeholder="Application Link" class="input" value="<%= j.getJob_apply_link() %>" required><br><br>
                            <button class="card-btn" type="submit">Update Job</button>
                        </form>
                        <% } %>
                        <%	} %>
                    </div>
                </section>
            </div>
        </div>
    </div>

    <script>
        function showSection(sectionId) {
            // Hide all sections
            const sections = document.querySelectorAll('.section');
            sections.forEach(section => section.style.display = 'none');
            
            // Show selected section
            document.getElementById(sectionId).style.display = 'block';
        }

        function togglePostJob() {
            const form = document.getElementById("jobForm");
            form.style.display = form.style.display === "none" ? "block" : "none";
        }

        function toggleEditJob(button) {
            const jobId = button.getAttribute('data-job-id');
            const form = document.getElementById("editJobForm" + jobId);
            form.style.display = form.style.display === "none" ? "block" : "none";
        }

        // Show jobs by default
        showSection('jobs');
    </script>

</body>

</html>