<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.crud.Model.Question,com.crud.Model.Option, java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>

<%

    List<Question> questions = (List<Question>) request.getAttribute("questions");
    boolean navAllowed = (Boolean) request.getAttribute("navigationAllowed");
    String examId = (String) request.getAttribute("examId");
    
%>

<!DOCTYPE html>
<html>
<head>
    <title>Quizello Exam</title>
    <link rel="stylesheet" href="CSS/question.css" />
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>
	<div class="container">
	    <h1 class="title">Quizello Examination</h1>

	    <form id="submit-form" action="SubmitExamServlet" method="post">
	        <!-- Student ID -->
	        <input type="hidden" name="studentId" value="<%=student.getId() %>" />
	        <input type="hidden" name="examId" value="<%= examId %>" />
	        <input type="hidden" name="totalQuestions" value="<%= questions.size() %>" />

	        <% for (int i = 0; i < questions.size(); i++) {
	            Question q = questions.get(i);
	        %>
	        <div class="question" style="<%= i == 0 ? "" : "display:none;" %>">
	            <p><%= "Q" + q.getQNum() + ": " + q.getQuestionText() %></p>
	            <div class="option">
	                <% for (Option opt : q.getOptions()) { %>
	                <label>
	                    <input type="radio" name="answer_<%= q.getQNum() %>" value="<%= opt.getAnsId() %>" />
	                    <%= opt.getText() %>
	                </label>
	                <% } %>
	            </div>
	        </div>
	        <% } %>

	        <div class="nav-buttons">
	            <button id="prev-btn" type="button" onclick="goToPrevious()">Previous</button>
	            <button id="next-btn" type="button" onclick="goToNext()">Next</button>
	            <button id="submit-btn" type="submit" style="display:none;">Submit</button>
	        </div>
	    </form>
	</div>

	<script>
	    const isNavigationLocked = <%= !navAllowed %>;
	    const questionDivs = document.querySelectorAll(".question");
	    let currentIndex = 0;

	    window.onload = () => {
	        if (isNavigationLocked) {
	            document.getElementById('prev-btn').disabled = true;
	        }
	    };

	    function showQuestion(index) {
	        questionDivs.forEach((div, i) => {
	            div.style.display = i === index ? 'block' : 'none';
	        });

	        document.getElementById('prev-btn').disabled = index === 0 || isNavigationLocked;
	        document.getElementById('next-btn').disabled = index === questionDivs.length - 1;
	        document.getElementById('submit-btn').style.display = index === questionDivs.length - 1 ? 'inline-block' : 'none';
	    }

	    function goToPrevious() {
	        if (currentIndex > 0 && !isNavigationLocked) {
	            currentIndex--;
	            showQuestion(currentIndex);
	        }
	    }

	    function goToNext() {
	        if (currentIndex < questionDivs.length - 1) {
	            currentIndex++;
	            showQuestion(currentIndex);
	        }
	    }

	    showQuestion(currentIndex);
	</script>
</body>
</html>
