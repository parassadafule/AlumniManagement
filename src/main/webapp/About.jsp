<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>

<%
	Users user = (Users)session.getAttribute("currentUser");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <title>About | GradLink</title>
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
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">MyStory</span>
                    <span class="menu-item" onclick="showSection('about')">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="window.location.href='AlumniDirectory.jsp'">Directory</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Events</span>
                    <span class="menu-item" onclick="window.location.href='Jobs.jsp'">Jobs</span>
                    <span class="menu-item" onclick="window.location.href='Mentorship.jsp'">Mentorship</span>
                    <span class="menu-item" onclick="window.location.href='Stories.jsp'">Stories</span>
                    <span class="menu-item" onclick="showSection('about')">About</span>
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
                <!-- About Section -->
                <section id="about" class="section">
                    <label class="title">About GradLink</label><br><br>
                    <div class="about">
                        <div class="card">
                            <p class="card-desc">GradLink is a comprehensive alumni management platform designed to connect students and alumni, fostering professional growth and lifelong learning. Our platform provides tools for networking, mentorship, event management, job postings, and sharing success stories.</p>
                            <p class="card-desc">Whether you're a recent graduate seeking guidance or an experienced professional looking to give back, GradLink bridges the gap between academia and the professional world.</p>
                            <p class="card-desc">Key features include:</p>
                            <ul class="card-desc">
                                <li>Alumni Directory for networking</li>
                                <li>Event management and registration</li>
                                <li>Job board for career opportunities</li>
                                <li>Mentorship programs</li>
                                <li>Success stories sharing</li>
                            </ul>
                        </div>
                    </div>
                </section>
            </div>
        </div>
    </div>

</body>

</html>