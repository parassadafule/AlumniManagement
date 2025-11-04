<!DOCTYPE html>
<html lang="en">

<head>
    <title>Register to GradLink | GradLink</title>
    <link rel="icon" href="img/Logo.png" type="image/x-icon">
    <link href='https://fonts.googleapis.com/css?family=Montserrat' rel='stylesheet'>
    <link rel="stylesheet" href="css/register.css">
</head>

<body>
    <div class="register-card" id="register">
        <div class="student-card" id="student-btn">
            <div class="student-img">
                <img src="img/graduate.png" alt="" style="width: 100%;">
            </div>
            <div>
                <h3>Register as Student</h3>
            </div>
        </div>
        <div class="alumni-card" id="alumni-btn">
            <div style="margin-left: 30px;">
                <h3>Register as Alumni</h3>
            </div><br>
            <div class="alumni-img">
                <img src="img/graduated.png" alt="" style="width: 100%;">
            </div><br>
        </div>
    </div>

    <div class="form-container">
        <form id="student-form" method="POST" action="StudentRegister" class="form" style="display:none;">
            <h2 class="signup-text">Student Registration</h2><br>
            
            <!-- Status Messages for Student Form -->
            <%
                String studentStatus = (String) request.getAttribute("status");
                if (studentStatus != null && !studentStatus.isEmpty()) {
                    String messageClass = studentStatus.contains("successful") ? "success-message" : "error-message";
            %>
            <div class="<%= messageClass %>">
                <%= studentStatus %>
            </div>
            <%
                }
            %>
            
            <span><b>Student Name</b></span><br>
            <input type="text" class="input" name="name" required><br><br>
            <span><b>Student E-mail</b></span><br>
            <input type="email" class="input" name="email" required><br><br>
            <span><b>Student Mobile</b></span><br>
            <input type="number" class="input" name="mobile" required><br><br>
            <span><b>Student Department</b></span><br>
            <select name="department" required>
                <option value="CSE">CSE</option>
                <option value="ENTC">ENTC</option>
                <option value="AIDS">AIDS</option>
                <option value="MECH">MECH</option>
            </select><br><br>
            <span><b>Student Graduated Year</b></span><br>
            <input type="number" class="input" name="grad_year" required><br><br>
            <span><b>Set Username</b></span><br>
            <input type="text" class="input" name="username" required><br><br>
            <span><b>Set Password</b></span><br>
            <input type="password" class="input" name="password" required><br><br>
            <button class="register-btn">Register! <img src="img/right-arrow.png" style="height: 5vh;"></button>
        </form>

        <form id="alumni-form" method="POST" action="AlumniRegister" class="form" style="display:none;">
            <h2 class="signup-text">Alumni Registration</h2><br>
            
            <!-- Status Messages for Alumni Form -->
            <%
                String alumniStatus = (String) request.getAttribute("status");
                if (alumniStatus != null && !alumniStatus.isEmpty()) {
                    String messageClass = alumniStatus.contains("successful") ? "success-message" : "error-message";
            %>
            <div class="<%= messageClass %>">
                <%= alumniStatus %>
            </div>
            <%
                }
            %>
            
            <span><b>Alumni Name</b></span><br>
            <input type="text" class="input" name="name" required><br><br>
            <span><b>Alumni E-mail</b></span><br>
            <input type="email" class="input" name="email" required><br><br>
            <span><b>Alumni Mobile</b></span><br>
            <input type="number" class="input" name="mobile" required><br><br>
            <span><b>Alumni Department</b></span><br>
            <select name="department" required>
                <option value="CSE">CSE</option>
                <option value="ENTC">ENTC</option>
                <option value="AIDS">AIDS</option>
                <option value="MECH">MECH</option>
            </select><br><br>
            <span><b>Alumni Graduated Year</b></span><br>
            <input type="number" class="input" name="grad_year" required><br><br>
            <span><b>Set Username</b></span><br>
            <input type="text" class="input" name="username" required><br><br>
            <span><b>Set Password</b></span><br>
            <input type="password" class="input" name="password" required><br><br>
            <button type="submit" class="register-btn">Register! <img src="img/right-arrow.png" style="height: 5vh;"></button>
        </form>
    </div>

    <script>
        document.getElementById('student-btn').addEventListener('click', function () {
            document.getElementById('student-form').style.display = 'flex';
            document.getElementById('student-form').style.placeItems = 'baseline';
            document.getElementById('student-form').style.flexDirection = 'column';
            document.getElementById('alumni-form').style.display = 'none';
            document.getElementById('register').style.display = 'none';
        });

        document.getElementById('alumni-btn').addEventListener('click', function () {
            document.getElementById('alumni-form').style.display = 'flex';
            document.getElementById('alumni-form').style.placeItems = 'baseline';
            document.getElementById('alumni-form').style.flexDirection = 'column';
            document.getElementById('student-form').style.display = 'none';
            document.getElementById('register').style.display = 'none';
        });        

    </script>

</body>

</html>