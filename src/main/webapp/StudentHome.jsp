<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.Student" %>
<%@ page import = "Entities.Stories" %>
<%@ page import = "Entities.Event" %>
<%@ page import = "Entities.MentorProgram" %>
<%@ page import = "Entities.MentorshipRequest" %>
<%@ page import = "Entities.Job" %>
<%@ page import = "DAO.StoriesDao" %>
<%@ page import = "DAO.EventDao" %>
<%@ page import = "DAO.MentorDao" %>
<%@ page import = "DAO.MentorshipDao" %>
<%@ page import = "DAO.JobDao" %>
<%@ page import = "java.util.ArrayList" %>
<%@ page import = "Helper.ConnectionProvider" %>
<%	
	Student stud = (Student)session.getAttribute("currentStudent");
	if(stud == null) {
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
    <title>Home Page GradLink | GradLink</title>
    <link rel="icon" href="img/Logo.png" type="image/x-icon">
    <link href='https://fonts.googleapis.com/css?family=Montserrat' rel='stylesheet'>
    <link rel="stylesheet" href="https://use.typekit.net/oov2wcw.css">
    <link rel="stylesheet" href="css/student-home.css" type="text/css">
</head>

<body>

    <div class="container">
        <div class="left-container">
            <div class="nav-side">
                <img src="img/Logo.png" alt="" width="80%" style="border-radius: 20px;"><br><br>
                <div class="nav-menu">
                    <span class="menu-item" onclick="showSection('dashboard')">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="showSection('events')">Events</span>
                    <span class="menu-item" onclick="showSection('jobs')">Jobs</span>
                    <span class="menu-item" onclick="showSection('mentorship')">Mentorship</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">Stories</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                </div>
                <div class="profile">
                    <img src="img/user.png" style="height: 5vh;" alt="">
                    <span><a href="StudentProfilePage.jsp">My Account</a></span>
                </div>
            </div>
        </div>
        <div class="right-container">
            <div class="nav-up div-border">
                <lable class="username">Welcome, <%=stud.getStudent_name() %></lable><br>
                <div class="logout">
                    <img src="img/out.png" style="height: 4vh;" alt="">
                    <form action="LogOut" method="post">
                        <button class="card-btn" type="submit">Logout</button>
                    </form>
                </div>
            </div>
    
            <div class="main">
                <div class="welcome-section">
                    <p>Your profile is up-to-date! Explore to stay connected with the alumni network.</p>
                </div>
            
                <!-- Dashboard Section -->
                <section id="dashboard" class="section">
                    <label class="title">Dashboard</label><br><br>
                    <div class="dashboard-cards">
                        <div class="card">
                            <span class="card-title">Success Stories</span>
                            <p class="card-desc">Explore inspiring success stories from alumni and their remarkable accomplishments across various fields.</p>
                            <button class="card-btn" onclick="window.location.href='Stories.jsp'">View Stories <img src="img/right-arrow.png" style="height: 5vh;"></button>
                        </div>
                        <div class="card">
                            <span class="card-title">Mentorship Programs</span>
                            <p class="card-desc">Connect with experienced alumni mentors who can guide you in your career journey and personal development.</p>
                            <button class="card-btn" onclick="window.location.href='Mentorship.jsp'">View Programs <img src="img/right-arrow.png" style="height: 5vh;"></button>
                        </div>
                        <div class="card">
                            <span class="card-title">Your Account</span>
                            <p class="card-desc">Track your account, and more.</p>
                            <button class="card-btn" onclick="window.location.href='StudentProfilePage.jsp'">View Account <img src="img/right-arrow.png" style="height: 5vh;"></button>
                        </div>
                    </div>
                </section>
                
                <!-- Events Section -->
                <section id="events" class="section">
                    <label class="title">All Events</label><br><br>
                    <div class="events-container">
                        <%	EventDao eventDao = new EventDao(ConnectionProvider.getConnection()) ;
                		ArrayList<Event> allEvents = eventDao.getAllEvents();
                		for(Event e : allEvents){
                	%>
                        <div class="card">
                            <span class="card-title"><%= e.getTitle() %></span>
                            <p class="card-desc"><%= e.getDescription() %></p>
                            <p class="card-desc">Date: <%= e.getEvent_date() %></p>
                            <p class="card-desc">Location: <%= e.getLocation() %></p>
                            <p class="card-desc">Organizer: <%= e.getOrganizer_username() %></p>
                        </div>
                        <%	} %>
                    </div>
                </section>
            
                <!-- Mentorship Section -->
                <section id="mentorship" class="section">
                    <label class="title">Mentorship Programs</label><br><br>
                    <h3>Applied Mentorships</h3><br>
                    <div class="mentorship-container">
                        <%	MentorshipDao mentorshipDao = new MentorshipDao(ConnectionProvider.getConnection()) ;
                		ArrayList<MentorshipRequest> appliedRequests = mentorshipDao.getRequestsForStudent(stud.getStudent_username());
                		if(appliedRequests.isEmpty()){
                	%>
                        <p>No applied mentorships yet.</p>
                        <%	} else {
                			for(MentorshipRequest req : appliedRequests){
                	%>
                        <div class="card">
                            <span class="card-title">Request to <%= req.getAlumni_username() %></span>
                            <p class="card-desc"><%= req.getMessage() %></p>
                            <p class="card-desc">Status: <%= req.getStatus() %></p>
                            <p class="card-desc">Requested on: <%= req.getRequested_date() %></p>
                        </div>
                        <%	} %>
                        <%	} %>
                    </div><br>
                    <h3>Available Programs</h3><br>
                    <div class="mentorship-container">
                        <%	MentorDao mentorDao = new MentorDao(ConnectionProvider.getConnection()) ;
                		ArrayList<MentorProgram> allPrograms = mentorDao.getAllPrograms();
                		for(MentorProgram prog : allPrograms){
                			// Check if student has already applied
                			boolean hasApplied = false;
                			for(MentorshipRequest req : appliedRequests){
                				if(req.getAlumni_username().equals(prog.getMentor_name())){
                					hasApplied = true;
                					break;
                				}
                			}
                			if(!hasApplied){
                	%>
                        <div class="card">
                            <span class="card-title"><%= prog.getProgram_name() %> by <%= prog.getMentor_name() %></span>
                            <p class="card-desc">Type: <%= prog.getProgram_type() %></p>
                            <p class="card-desc">Location: <%= prog.getProgram_location() %></p>
                            <button class="card-btn" onclick="applyForMentorship('<%= prog.getMentor_name() %>', '<%= prog.getProgram_name() %>')">Apply</button>
                        </div>
                        <%	} %>
                        <%	} %>
                    </div>
                    <form id="mentorshipForm" method="POST" action="RequestMentorship" style="display: none;">
                        <input type="hidden" name="student_username" value="<%= stud.getStudent_username() %>">
                        <input type="hidden" name="alumni_username" id="alumniUsername">
                        <input type="hidden" name="message" id="mentorshipMessage">
                        <input type="hidden" name="status" value="pending">
                    </form>
                </section>
            
                <!-- Jobs Section -->
                <section id="jobs" class="section">
                    <label class="title">Available Jobs</label><br><br>
                    <div class="jobs-container">
                        <%	JobDao jobDao = new JobDao(ConnectionProvider.getConnection()) ;
                		ArrayList<Job> allJobs = jobDao.getAllJobs();
                		for(Job j : allJobs){
                	%>
                        <div class="card">
                            <span class="card-title"><%= j.getTitle() %> at <%= j.getCompany() %></span>
                            <p class="card-desc"><%= j.getDescription() %></p>
                            <p class="card-desc">Location: <%= j.getLocation() %></p>
                            <p class="card-desc">Posted by: <%= j.getPosted_by_username() %> on <%= j.getPosted_date() %></p>
                            <a href="<%= j.getJob_apply_link() %>" target="_blank" class="card-btn">Apply</a>
                        </div>
                        <%	} %>
                    </div>
                </section>
            
            </div>
        </div>
    </div>

    <script src="js/student-home.js"></script>

    <script>
        function applyForMentorship(alumniUsername, programName) {
            const message = prompt("Enter a message for your mentorship request to " + alumniUsername + " for " + programName + ":");
            if (message) {
                document.getElementById("alumniUsername").value = alumniUsername;
                document.getElementById("mentorshipMessage").value = message;
                document.getElementById("mentorshipForm").submit();
            }
        }
    </script>