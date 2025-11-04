<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.Stories" %>
<%@ page import = "DAO.StoriesDao" %>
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
	
	StoriesDao storiesDao = new StoriesDao(ConnectionProvider.getConnection());
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <title>Stories | GradLink</title>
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
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Post Mentorship Program</span>
                    <span class="menu-item" onclick="showSection('stories')">MyStory</span>
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Events</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Jobs</span>
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Mentorship</span>
                    <span class="menu-item" onclick="showSection('stories')">Stories</span>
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
                <!-- Stories Section -->
                <section id="stories" class="section">
                    <label class="title">Stories</label><br><br>
                    <% if(user.getUser_type().equals("alumni")) { 
                    	Stories s = (Stories)session.getAttribute("alumniStory");
                    %>
                    <div class="stories-container">
    				    <button class="card-btn" onclick="toggleEditStory()">Edit Story<img src="img/right-arrow.png" style="height: 5vh;"></button><br>
    				    <form method="POST" action="UpdateStory" id="storyForm" style="display: none;">
    				        <textarea class="storyArea" name="story" rows="15" cols="100" required><%=s.getAlumni_story() %></textarea><br>
    				        <input type="hidden" name="username" value="<%= user.getUsername() %>">
    				        <button class="card-btn" type="submit">Save Story<img src="img/right-arrow.png" style="height: 5vh;"></button>
    				    </form>
    				</div>
                    <% } else { %>
                    <div class="stories-container">
                    	<% ArrayList<Stories> list = storiesDao.getAllCategories();
                    		for(Stories s : list) { %>
                        <article class="card">
                            <span class="card-title"><%= s.getAlumni_name() %></span>
                            <p class="card-desc"><%= s.getAlumni_story() %></p>
                            <button class="card-btn">Read Story <img src="img/right-arrow.png" style="height: 5vh;"></button>
                        </article>
                        <% } %>
                    </div>
                    <% } %>
                </section>
            </div>
        </div>
    </div>

    <script>
        function toggleEditStory() {
            const form = document.getElementById("storyForm");
            form.style.display = form.style.display === "none" ? "block" : "none";
        }
    </script>

</body>

</html>