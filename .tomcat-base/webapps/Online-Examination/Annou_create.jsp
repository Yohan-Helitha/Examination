<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Publish Announcement</title>
	<link rel="stylesheet" href="CSS/Annou_create.css">
	<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
		
</head>
<body>
    <div class="form-container">
    <h1><br>Create Announcement<br><br></h1>
    <form action="InsertServlet" method="post">
    
    	<input type="hidden" name="tid" value="<%=teacher.getId() %>">

        <label for="title">Announcement Title:</label><br>
        <input type="text" id="title" name="annou_title" placeholder="e.g., Quiz 1 Scheduled" required><br><br>

        <label for="date">Date:</label><br>
        <input type="date" id="date" name="date" required><br><br>

        <label for="audience">Select Target Audience:</label>

          <select id="audience" name="target_audience" required>
            <option value="students">Students</option>
            <option value="staff">Staff</option>
            <option value="both">Both</option>
          </select><br><br><br>

        <label for="description">Details:</label><br>
        <textarea id="description" name="details" rows="5" cols="40" ></textarea><br><br>

        <input type="submit" value="Post Announcement">

        
    </form>
    </div>

</body>
</html>