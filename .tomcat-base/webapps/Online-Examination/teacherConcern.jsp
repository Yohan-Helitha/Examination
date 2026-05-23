<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Concerns-Quizello</title>
        <link rel="stylesheet" href="CSS/TeacherView.css">
	    <link rel="stylesheet" href="CSS/teacher.css"/>
	    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
	    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>
    <body>
    
            <div class="view">
                <h2>Submitted Re-correction request</h2>
				<c:forEach var="con" items="${concernList}">
	                <div class="teacher">
	                    <label>Student name: ${con.name}</label><br>
	
	                    <label>Email: ${con.email}</label><br>
	
	                    <label>Quiz name: ${con.quizname}</label><br>
	
	                    <label>Module code: ${con.module}</label><br>
	
	                    <label>Date of attempt: ${con.date}</label><br>
	
	                    <label>Reason: ${con.reason}</label><br>
	                </div>
                </c:forEach>
            </div>
	
	<%@ include file = "WEB-INF/includes/_bottom.jsp" %>
	<script src="script.js"></script>
    </body>
</html>