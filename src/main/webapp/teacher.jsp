<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
    
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Exam Panel</title>
  <link rel="stylesheet" href="CSS/teacher.css"/>
  <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
           
    <div class="main-content">
        <div class="exam-section">
        	
        	<c:if test="${not empty message}">
    			<p style="color: green;">${message}</p>
			</c:if>

            <button class="create-btn" onclick = "location.href = 'createExam.jsp'">+ Create Exam</button>
        	<p>Total Exams: ${fn:length(examList)}</p>
        	
        	<div class="exam-nav">
    			<button onclick="showSection('pending')">Pending</button>
			    <button onclick="showSection('started')">Started</button>
			    <button onclick="showSection('ended')">Ended</button>
			</div>
        
        	<!-- PENDING -->
			<div class="card-container" id="pendingSection">
			    <c:forEach var="exam" items="${sessionScope.examList}">
			        <c:if test="${exam.status == 'PENDING'}">
			            <div class="card">
			              <div class="card-header">
			                <h2>${exam.code} - ${exam.name}</h2>
			                <div class="card-actions">
			                  <a href="editExam.jsp?id=${exam.id}"><img src="Images/icons8-edit-48.png" alt="Edit"></a>
			                  <a href="ExamServlet?action=delete&id=${exam.id}"><img src="Images/icons8-delete-48.png" alt="Delete"></a>
			                </div>
			              </div>	
			              <div class="card-body">
			              	<p><strong>Start Time:</strong> ${exam.id}</p>
			                <p><strong>Start Time:</strong> ${exam.stime}</p>
			                <p><strong>Duration:</strong> ${exam.etime}</p>
			                <p><strong>Quiz Password:</strong> ${exam.pwd}</p>
			                <br>
			                <p class="status" style = "align-item: center;">
				                <strong>Status:</strong> 
				                <span class="status-dot pending"></span> Pending
				            </p>
			                <br>
			                <a href="ExamServlet?action=start&id=${exam.id}" class="btn">Start</a>
			              </div>
			            </div>
			        </c:if>
			    </c:forEach>
			</div>
			
			<!-- STARTED -->
			<div class="card-container" id="startedSection" style="display:none;">
			    <c:forEach var="exam" items="${sessionScope.examList}">
			        <c:if test="${exam.status == 'Start'}">         
			            <div class="card">
			              <div class="card-header">
			                <h2>${exam.code} - ${exam.name}</h2>
			              </div>
			              <div class="card-body">
			                <p><strong>Start Time:</strong> ${exam.stime}</p>
			                <p><strong>Duration:</strong> ${exam.etime}</p>
			                <p class="status" style = "align-item: center;">
				                <strong>Status:</strong> 
				                <span class="status-dot pending"></span> Started
				            </p>
			                <br>
			                <a href="ExamServlet?action=end&id=${exam.id}" class="btn">End</a>
			              </div>
			            </div>
			        </c:if>
			    </c:forEach>
			</div>
			
			<!-- ENDED -->
			<div class="card-container" id="endedSection" style="display:none;">
			    <c:forEach var="exam" items="${sessionScope.examList}">
			        <c:if test="${exam.status == 'Ended'}">
			            <div class="card">
			              <div class="card-header">
			                <h2>${exam.code} - ${exam.name}</h2>
			              </div>
			              <div class="card-body">
			                <p><strong>Start Time:</strong> ${exam.stime}</p>
			                <p><strong>Duration:</strong> ${exam.etime}</p>
			                <p class="status" style = "align-item: center;">
				                <strong>Status:</strong> 
				                <span class="status-dot pending"></span> Ended
				            </p>
			              </div>
			            </div>
			        </c:if>
			    </c:forEach>
			</div>

            
         </div>
      
    </div>

	
	<%@ include file = "WEB-INF/includes/_bottom.jsp" %>
	<script src="script.js"></script>

    <script>

    function showSection(sectionName) {
        const sections = ['pending', 'started', 'ended'];

        // Show/hide sections
        sections.forEach(sec => {
            const element = document.getElementById(sec + 'Section');
            if (element) {
                element.style.display = (sec === sectionName) ? 'flex' : 'none';
            }
        });

        // Handle active button styling
        const buttons = document.querySelectorAll('.exam-nav button');
        buttons.forEach(button => {
            button.classList.remove('active');
            if (button.textContent.toLowerCase() === sectionName.toLowerCase()) {
                button.classList.add('active');
            }
        });
    }

      </script>
  
</body>
</html>
