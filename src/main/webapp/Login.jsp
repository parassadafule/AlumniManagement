<!DOCTYPE html>
<html lang="en">

<head>
    <title>Login to your GradLink account | GradLink</title>
    <link rel="icon" href="img/Logo.png" type="image/x-icon">
    <link href='https://fonts.googleapis.com/css?family=Montserrat' rel='stylesheet'>
    <link rel="stylesheet" href="css/login.css">
</head>

<body>
    <div class="login-card">
        <div class="login-img">
            <img src="img/alumni.jpg" alt="">
        </div>
        <div class="login-form">
            <!-- Status Messages -->
            <%
                String statusMessage = (String) request.getAttribute("status");
                if (statusMessage != null && !statusMessage.isEmpty()) {
                    String messageClass = statusMessage.contains("successful") ? "success-message" : "error-message";
            %>
            <div class="<%= messageClass %>">
                <%= statusMessage %>
            </div>
            <%
                }
            %>
            
            <form method="POST" action="LoginServlet">
                <span class="login-text">Login...</span><br><br><br>
                <span><b>Username</b></span><br><br>
                <input type="text" class="input" name="username" required><br><br><br>
                <span><b>Password</b></span><br><br>
                <input type="password" class="input" name="password" required><br><br>
                <input class="button" type="submit" value="Login" name="login_btn"><br><br>
                <span style="margin-left: 45px;">Not an account </span><a href="Register.jsp">Register</a>
            </form>
        </div>
    </div>

</body>

</html>