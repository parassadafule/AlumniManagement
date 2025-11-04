<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import = "Entities.Users" %>
<%@ page import = "Entities.Alumni" %>
<%@ page import = "DAO.AlumniDao" %>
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
	
	AlumniDao alumniDao = new AlumniDao(ConnectionProvider.getConnection());
	ArrayList<Alumni> allAlumni = alumniDao.getAllAlumni();
	String searchTerm = request.getParameter("search");
	if(searchTerm != null && !searchTerm.trim().isEmpty()) {
		// Filter alumni based on search term
		ArrayList<Alumni> filteredAlumni = new ArrayList<>();
		for(Alumni a : allAlumni) {
			if(a.getAlumni_name().toLowerCase().contains(searchTerm.toLowerCase()) ||
			   a.getAlumni_department().toLowerCase().contains(searchTerm.toLowerCase()) ||
			   String.valueOf(a.getAlumni_graduated_year()).contains(searchTerm)) {
				filteredAlumni.add(a);
			}
		}
		allAlumni = filteredAlumni;
	}
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <title>Alumni Directory | GradLink</title>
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
                    <span class="menu-item" onclick="window.location.href='About.jsp'">About</span>
                    <%
                        } else {
                    %>
                    <span class="menu-item" onclick="window.location.href='StudentHome.jsp'">Home</span>
                    <span class="menu-item" onclick="showSection('directory')">Directory</span>
                    <span class="menu-item" onclick="window.location.href='Events.jsp'">Events</span>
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
                <!-- Directory Section -->
                <section id="directory" class="section">
                    <label class="title">Alumni Directory</label><br><br>
                    <div class="search-bar">
                        <input type="text" id="searchInput" placeholder="Search by name, department, or graduation year..." class="input" value="<%= searchTerm != null ? searchTerm : "" %>">
                        <button class="card-btn" onclick="searchAlumni()">Search</button>
                    </div><br>
                    <div class="directory-container">
                        <% if(allAlumni.isEmpty()) { %>
                        <p>No alumni found matching your search criteria.</p>
                        <% } else { %>
                        <% for(Alumni a : allAlumni) { %>
                        <div class="card">
                            <div class="alumni-info">
                                <img src="img/user.png" alt="Alumni Avatar" class="alumni-avatar">
                                <div class="alumni-details">
                                    <span class="card-title"><%= a.getAlumni_name() %></span>
                                    <p class="card-desc">Department: <%= a.getAlumni_department() %></p>
                                    <p class="card-desc">Graduation Year: <%= a.getAlumni_graduated_year() %></p>
                                    <p class="card-desc">Email: <%= a.getAlumni_email() %></p>
                                    <p class="card-desc">Mobile: <%= a.getAlumni_mobile() %></p>
                                </div>
                            </div>
                        </div>
                        <% } %>
                        <% } %>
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

        function searchAlumni() {
            const searchTerm = document.getElementById('searchInput').value;
            // For now, just reload the page with search parameter
            window.location.href = 'AlumniDirectory.jsp?search=' + encodeURIComponent(searchTerm);
        }

        // Show directory by default
        showSection('directory');
    </script>

</body>

</html>