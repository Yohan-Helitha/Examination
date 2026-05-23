<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Question</title>
<link rel="stylesheet" href="CSS/Form.css">
<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>
<div class="q_form-container">
    <h1>Edit Question</h1>
    
    <form action="UpdateQuestionServlet" method="post" class="q_form-group">
        <input type="hidden" name="q_num" value="${question.q_num}">
        <input type="hidden" name="q_banknum" value="${question.q_banknum}">
        
        <div class="q_form-group">
            <label>Question:</label>
            <textarea name="question" class="q_form-group">${question.question}</textarea>
        </div>
        
        <h3>Answers:</h3>
        
        <c:forEach items="${answers}" var="answer" varStatus="loop">
            <div class="answer-option">
                <input type="radio" name="correctAnswer" value="${loop.index+1}" 
                       ${answer.type == 'c' ? 'checked' : ''}>
                <label>Answer ${loop.index+1}:</label>
                <input type="hidden" name="ans_id${loop.index+1}" value="${answer.ans_id}">
                <input type="text" name="answer${loop.index+1}" value="${answer.answer}">
            </div>
        </c:forEach>
        
        <button type="submit" class="q_submit-btn">Update Question</button>
    </form>
</div>
</body>
</html>