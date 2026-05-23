<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
   
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>
    <link rel="stylesheet" href="CSS/SP.css">
    <link rel="stylesheet" href="CSS/list.css">
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">

    <script>
      function showSection(id) {
        const sections = document.querySelectorAll('.section');
        sections.forEach(section => section.style.display = 'none');
    
        const selected = document.getElementById(id);
        if (selected) selected.style.display = 'block';
      }
    </script>
</head>

<body>

    <section class="hero-section">

	<%@ include file="WEB-INF/includes/_side.jsp"%>

        <div class="profile-body">
          
          <div class ="row">
              <div class="col-mid-4 mt-1">
                  <div class="card text-center sidebar">
                      <div class="card-body">
                        <img src="Images/prof.jpg" class="profpic" width="150">
                        <h1>AYESHA RAYMEN</h1>
                          <div class="mt-3">
                              <a href="#" onclick="showSection('personal-info')">Personal Information</a>
                              <a href="StudentResultServlet">Exam Information</a>
                              <a href="#" onclick="showSection('change-pwd')">Change Password</a>
                              <a href="LogoutServlet">Signout</a>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-mid-8 mt-1">
                  <div class="section" id="personal-info">
                      <h3>Personal Information</h3>
                      <div class="info"><strong>Date of Birth:</strong> <span><%=student.getBday() %></span></div>
                      <div class="info"><strong>Gender:</strong> <span>Male</span></div>
                      <div class="info"><strong>Phone Number:</strong> <span><%=student.getPhone() %></span></div>
                      <div class="info"><strong>Email:</strong> <span><%=student.getEmail() %></span></div><br>
                      <h3>Academic Information</h3>
                      <div class="info"><strong>Program:</strong> <span><%=student.getDegree() %></span></div>
                      <div class="info"><strong>Year/Semester:</strong> <span>Year 2 Semester 1</span></div>
                      <div class="info"><strong>Enrolled Subjects:</strong> <span>Data Structures, Operating Systems, Web Development</span></div>
                      <button>Edit</button>
                  </div>

                  <div class="section" id="examination" style="display: none;">
                    <h3>Exam Information</h3>
                    <div class="exam-table-container">
                      <table class="exam-table">
                        <thead>
                          <tr>
                            <th>Module</th>
                            <th>Start Time</th>
                            <th>Total Question</th>
                            <th>Result</th>
                          </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="res" items="${examResults}">
						    <tr>
						      <td>${res.module}</td>
						      <td>${res.startTime}</td>
						      <td>${res.totalQuestions}</td>
						      <td><fmt:formatNumber value="${res.marks}" type="number" maxFractionDigits="2"/>%</td>
						    </tr>
						  </c:forEach>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  <div class="section" id="change-pwd" style="display: none;">
                    <h3>Change Password</h3>
                    <form action="change-password-action.php" method="POST">
                      <div class="info">
                        <label for="current-password"><strong>Current Password:</strong></label>
                        <input type="password" id="current-password" name="current-password" required>
                      </div>
                  
                      <div class="info">
                        <label for="new-password"><strong>New Password:</strong></label>
                        <input type="password" id="new-password" name="new-password" required>
                      </div>
                  
                      <div class="info">
                        <label for="confirm-password"><strong>Confirm New Password:</strong></label>
                        <input type="password" id="confirm-password" name="confirm-password" required>
                      </div>
                  
                      <div class="info">
                        <button type="submit">Change Password</button>
                      </div>
                    </form>
                  </div>
              </div>
          </div>
        </div>
  </section>
  
  <script>
  window.onload = function () {
    const sectionToShow = '<%= request.getAttribute("showSection") != null ? request.getAttribute("showSection") : "personal-info" %>';
    showSection(sectionToShow);
  };
</script>
  
    
</body>
</html>