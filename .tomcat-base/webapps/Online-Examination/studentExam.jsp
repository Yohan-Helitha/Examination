<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Exam - Quizello</title>
	<link rel="stylesheet" href="CSS/studentExam.css">
	<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>

	<div class="result">
		<%@ include file="WEB-INF/includes/_side.jsp" %>
	</div>
	
	<div class="search-exam">
	    <form action="ExamSearchServlet" method="post" class="search-form">
	    	<input type="hidden" name="action" value="search">
	        <label>Exam ID:</label>
	        <input type="text" name="examId" placeholder="Enter Exam ID" required />
	
	        <label>Module Code:</label>
	        <input type="text" name="moduleCode" placeholder="Enter Module Code" required />
	
	        <button type="submit">Search</button>
	    </form>
	</div>

	<c:if test="${not empty message}">
	    <div class="alert">${message}</div>
	</c:if>
	
	<c:if test="${not empty exam}">
	    <div class="exam-card-container">
	        <div class="card">
	            <h2>${exam.code} - ${exam.name}</h2>
	            <p><strong>Start Time:</strong> ${exam.stime}</p>
	            <p><strong>Duration :</strong> ${exam.etime}</p>
	            <p><strong>Instruction:</strong> ${exam.ins}</p>
	            <button 
	                type="button"
	                data-examid="${exam.id}" 
	                data-pwd="${fn:escapeXml(exam.pwd)}"
	                data-qbank="${exam.qubankId}"
	                onclick="openPasswordPrompt(this)">
	                Enter Exam
	            </button>
	        </div>
	    </div>
	</c:if>
	
	<!-- Password Modal -->
	<div id="passwordModal" style="display:none; position:fixed; top:30%; left:35%; background:#fff; padding:20px; border:1px solid #ccc; border-radius:8px; z-index:1000;">
	    <form action="ExamSearchServlet" method="post">
	        <input type="hidden" name="action" value="validate">	    	
	        <input type="hidden" name="examId" id="modalExamId" />
	        <input type="hidden" name="actualPwd" id="modalActualPwd" />
	        <input type="hidden" name="qbank" id="qbank">
	        
	        <label>Enter Exam Password:</label>
	        <input type="password" name="enteredPwd" required />
	        <br><br>
	        <button type="submit">Submit</button>
	        <button type="button" onclick="closePasswordPrompt()">Cancel</button>
	    </form>
	</div>
	
	<!-- JavaScript -->
	<script>
	function openPasswordPrompt(button) {
	    const examId = button.getAttribute("data-examid");
	    const actualPwd = button.getAttribute("data-pwd");
	    const qbank = button.getAttribute("data-qbank");
	
	    document.getElementById("modalExamId").value = examId;
	    document.getElementById("modalActualPwd").value = actualPwd;
	    document.getElementById("qbank").value = qbank;
	
	    document.getElementById("passwordModal").style.display = "block";
	}
	
	function closePasswordPrompt() {
	    document.getElementById("passwordModal").style.display = "none";
	}
	</script>


</body>
</html>