<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Quizello - Teacher Login</title>
  <link rel = "stylesheet" href = "CSS/teacherlogin.css">
  <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>

    <div class="background-overlay"></div>
        <div class="login-container">
            <h2>TEACHER SIGN IN</h2>

		<% String error = (String) request.getAttribute("error"); %>
			<% if (error != null) { %>
			    <div style="color: red; margin-bottom: 10px; text-align: center;">
			        <%= error %>
			    </div>
		<% } %>

            <form action="TeacherLoginServlet" method="post">
                <input type="text" class="input-field" placeholder="Username" name="email"/>
                <input type="password" class="input-field" placeholder="Password" name="pwd"/>
                <button class="login-btn" type = "submit">Login</button>
            </form>

            <div class="divider"></div>
            
            <div class="bottom-text">
            Don’t have an account? <br>
            <a href="teacherSignup.jsp">Create New Account</a>
            </div>
        </div>

</body>
</html>
