<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.Event" %>
<%@ page import = "DAO.EventDao" %>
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
    <title>Events | GradLink</title>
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
                    <span class="menu-item" onclick="showSection('events')">Host Event</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Post Job</span>
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Post Mentorship Program</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">MyStory</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="showSection('events')">Events</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Jobs</span>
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
                <!-- Events Section -->
                <section id="events" class="section">
                    <label class="title">Events</label><br><br>
                    
                    <!-- Status Messages -->
                    <%
                        String status = request.getParameter("status");
                        if ("success".equals(status)) {
                    %>
                    <div class="success-message">
                        Event created successfully!
                    </div>
                    <%
                        } else if ("fail".equals(status)) {
                    %>
                    <div class="error-message">
                        Failed to create event. Please try again.
                    </div>
                    <%
                        }
                    %>
                    
                    <% if(user.getUser_type().equals("alumni")) { %>
                    <button class="card-btn" onclick="toggleCreateEvent()">Create Event</button><br><br>
                    <form method="POST" action="CreateEvent" id="eventForm" style="display: none;">
                        <input type="text" name="title" placeholder="Event Title" class="input" required><br><br>
                        <textarea name="description" placeholder="Event Description" rows="4" class="input" required></textarea><br><br>
                        <input type="date" name="event_date" class="input" required><br><br>
                        <input type="text" name="location" placeholder="Location" class="input" required><br><br>
                        <input type="hidden" name="organizer_username" value="<%= user.getUsername() %>">
                        <button class="card-btn" type="submit">Create Event</button>
                    </form><br>
                    <% } %>
                    <div class="events-container">
                        <%	EventDao eventDao = new EventDao(ConnectionProvider.getConnection()) ;
                		ArrayList<Event>list = eventDao.getAllEvents();
                		
                		for(Event e:list){
                	%>
                        <div class="card">
                            <span class="card-title"><%= e.getTitle() %></span>
                            <p class="card-desc"><%= e.getDescription() %></p>
                            <p class="card-desc">Date: <%= e.getEvent_date() %></p>
                            <p class="card-desc">Location: <%= e.getLocation() %></p>
                            <p class="card-desc">Organized by: <%= e.getOrganizer_username() %></p>
                            <% if(!user.getUser_type().equals("alumni")) { %>
                            <button class="card-btn">Register <img src="img/right-arrow.png" style="height: 5vh;"></button>
                            <% } %>
                            <% if(user.getUser_type().equals("alumni") && user.getUsername().equals(e.getOrganizer_username())) { %>
                            <button class="card-btn" data-event-id="<%= e.getEvent_id() %>" onclick="toggleEditEvent(this)">Edit</button>
                            <form method="post" action="DeleteEvent" style="display: inline;">
                                <input type="hidden" name="event_id" value="<%= e.getEvent_id() %>">
                                <button class="card-btn" type="submit" onclick="return confirm('Are you sure you want to delete this event?')">Delete</button>
                            </form>
                            <% } %>
                        </div>
                        <% if(user.getUser_type().equals("alumni") && user.getUsername().equals(e.getOrganizer_username())) { %>
                        <form method="POST" action="UpdateEvent" id="editForm<%= e.getEvent_id() %>" style="display: none; margin-top: 10px;">
                            <input type="hidden" name="event_id" value="<%= e.getEvent_id() %>">
                            <input type="text" name="title" placeholder="Event Title" class="input" value="<%= e.getTitle() %>" required><br><br>
                            <textarea name="description" placeholder="Event Description" rows="4" class="input" required><%= e.getDescription() %></textarea><br><br>
                            <input type="date" name="event_date" class="input" value="<%= e.getEvent_date() %>" required><br><br>
                            <input type="text" name="location" placeholder="Location" class="input" value="<%= e.getLocation() %>" required><br><br>
                            <button class="card-btn" type="submit">Update Event</button>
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

        function toggleCreateEvent() {
            const form = document.getElementById("eventForm");
            form.style.display = form.style.display === "none" ? "block" : "none";
        }

        function toggleEditEvent(button) {
            const eventId = button.getAttribute('data-event-id');
            const form = document.getElementById("editForm" + eventId);
            form.style.display = form.style.display === "none" ? "block" : "none";
        }

        // Show events by default
        showSection('events');
    </script>

</body>

</html>