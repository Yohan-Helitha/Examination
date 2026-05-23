<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
<%
    if (teacher != null) {
        session.setAttribute("id", teacher.getId());
        
    }
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Lecturer Profile</title>
    <link rel="stylesheet" href="CSS/TP.css">
	<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
  	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <script>
	
	  function showSection(id) {
	    const sections = document.querySelectorAll('.section');
	    sections.forEach(section => section.style.display = 'none');
	    
	    const target = document.getElementById(id);
	    if (target) {
	      target.style.display = 'block';
	      localStorage.setItem('activeSection', id);
	    }
	  }

	  function openPopup() {
	    document.getElementById('popup').style.display = 'block';
	    document.getElementById('questionForm').reset();
	    setQuestionType('mcq');
	  }
	
	  function closePopup() {
	    document.getElementById('popup').style.display = 'none';
	    document.getElementById('questionForm').reset();
	    document.getElementById('answersContainer').innerHTML = '';
	  }

	  window.onload = function() {
	    const urlParams = new URLSearchParams(window.location.search);
	    const targetSection = urlParams.get('targetSection') || 
	                         localStorage.getItem('activeSection') || 
	                         'personal-info';
	    showSection(targetSection);
	
	    document.getElementById("questionForm")?.addEventListener("submit", function(event) {
	      event.preventDefault();
	      const question = document.getElementById("question").value;
	      const answers = Array.from(document.querySelectorAll("#answersContainer .answer-row")).map(row => ({
	        text: row.querySelector('input[type="text"]').value,
	        correct: row.querySelector('input[type="checkbox"]').checked
	      }));
	      
	      console.log("Submitted Question:", { question, answers });
	      alert("Question submitted. Check console for details.");
	      closePopup();
	    });

	    document.addEventListener('click', (event) => {
	      if (event.target.matches('.q_form')) {
	        closePopup();
	        closeViewQuestionPopup();
	        closeModulePopup();
	        closeUpdatePopup();
	      }
	    });

	
	    const now = new Date();
	    document.getElementById('dateTop').textContent = `\${String(now.getDate()).padStart(2, '0')}.\${String(now.getMonth() + 1).padStart(2, '0')}`;
	    document.getElementById('dateBottom').textContent = `${now.getFullYear()} ${now.toLocaleDateString('en-US', { weekday: 'long' }).toLowerCase()}`;
	  	};
  
	  	function openModulePopup() {
		  document.getElementById('modulePopup').style.display = 'block';
		  document.getElementById('moduleForm').reset();
		}
	
		function closeModulePopup() {
		  document.getElementById('modulePopup').style.display = 'none';
		}
		
		function fetchAnswers(q_num) {
		    console.log("Fetching answers for q_num:", q_num);

		    const url = "GetAnswerServlet?q_num=" + encodeURIComponent(q_num);
		    console.log("Request URL:", url);

		    return fetch(url)
		        .then(response => {
		            if (!response.ok) throw new Error('Network response was not ok');
		            return response.text();
		        })
		        .then(html => {
		            return { html: html };
		        });
		}

			function openViewQuestionPopup(button) {
			    const q_num = button.getAttribute('data-question-id');
			    const questionText = button.getAttribute('data-question-text');
			    
			    const popup = document.getElementById('viewQuestionPopup');
			    popup.querySelector('#viewQText').textContent = questionText;
			    popup.querySelector('#viewAnswersList').innerHTML = 'Loading answers...';
			    popup.style.display = 'block';
			    
			    console.log("Calling servlet with q_num:", q_num);
			    
			    fetchAnswers(q_num)
			        .then(data => {
			            popup.querySelector('#viewAnswersList').innerHTML = data.html;
			        })
			        .catch(error => {
			            console.error('Error:', error);
			            popup.querySelector('#viewAnswersList').innerHTML = 
			                '<li style="color:red">Error loading answers</li>';
			        });
			}

			function closeViewQuestionPopup() {
			    document.getElementById('viewQuestionPopup').style.display = 'none';
			}
			
			
			document.addEventListener('DOMContentLoaded', function() {
				document.addEventListener('click', function(event) {
				    if (event.target.classList.contains('view-question')) {
				        openViewQuestionPopup(event.target);
				    }
				});
			
			});


			function openPopupWithBankNum(q_banknum) {
			    document.querySelector('#questionForm input[name="q_banknum"]').value = q_banknum;
			    openPopup();
			}
			
			function openPopupWithBankNum(qBankNum) {
			    const popup = document.getElementById("popup");
			    const hiddenInput = document.getElementById("q_banknum");
			
			    popup.style.display = "block";
			    if (hiddenInput) {
			        hiddenInput.value = qBankNum;
			    }

			    setQuestionType('mcq');
			}
			
			function closePopup() {
			    document.getElementById("popup").style.display = "none";
			}
			
			function generateMCQFields() {
			    const container = document.getElementById("answersContainer");
			    container.innerHTML = `
			        <label>Answers:</label>
			        <input type="text" name="option1" placeholder="Option 1" required>
			        <input type="text" name="option2" placeholder="Option 2" required>
			        <input type="text" name="option3" placeholder="Option 3">
			        <input type="text" name="option4" placeholder="Option 4">
			        <label>Correct Option (e.g., 1, 2):</label>
			        <input type="number" name="correctOption" min="1" max="4" required>`;
			}
			</script>
</head>

<body>

        <div class="profile-body">
          
          <div class ="row">
              <div class="col-mid-4 mt-1">
                  <div class="card text-center sidebar">
                      <div class="card-body">
                        <img src="Images/prof.jpg" class="profpic" width="150">
                        <h1><%=teacher.getFname()%> <%=teacher.getLname() %></h1>
                          <div class="mt-3">
                              <a href="#" onclick="showSection('personal-info')">Personal Information</a>
                              <a href="#" onclick="showSection('examination')">Exam Information</a>
                              <a href="getModuleServlet?tid=${sessionScope.id}" onclick="showSection('question-bank')" onclick="showSection('question-bank')">Question bank</a>
                              <a href="#" onclick="showSection('change-pwd')">Change Password</a>
                              <a href="#">Signout</a>
                          </div>
                      </div>
                  </div>
              </div>
              <!-- Personal Info -->
              <div class="col-mid-8 mt-1">
                  <div class="section" id="personal-info">
                      <h3>Personal Information</h3>
                      <div class="info"><strong>Date of Birth:</strong> <span>2005-04-20</span></div>
                      <div class="info"><strong>Gender:</strong> <span>Male</span></div>
                      <div class="info"><strong>Phone Number:</strong> <span><%=teacher.getPhone() %></span></div>
                      <div class="info"><strong>Email:</strong> <span><%=teacher.getEmail() %></span></div><br>
                      <h3>Academic Information</h3>
                      <div class="info"><strong>University:</strong> <span><%=teacher.getUni() %></span></div>
                      <div class="info"><strong>Degree:</strong> <span><%=teacher.getDegree() %></span></div>
                      <div class="info"><strong>Designation:</strong> <span><%=teacher.getPost() %></span></div>
                      <button>Edit</button>
                  </div>

                  <!-- Exam Information -->
                  <div class="section" id="examination" style="display: none;">
                    <h3>Exam Information</h3>
                    <div class="exam-table-container">
                      <table class="exam-table">
                        <thead>
                          <tr>
                            <th>Module</th>
                            <th>Exam type</th>
                            <th>Status</th>
                            <th>Published date</th>
                            <th>Update</th>
                            <th>Delete</th>
                          </tr>
                        </thead>
                        <tbody>
                          <tr>
                            <td>Mathematics I</td>
                            <td>Midterm</td>
                            <td>Published</td>
                            <td>-</td>
                            <td><button class="manage-exam">Update</button></td>
                            <td><button class="manage-exam">Delete</button></td>
                          </tr>
                          <tr>
                            <td>Physics</td>
                            <td>Final</td>
                            <td>Pending</td>
                            <td>-</td>
                            <td><button class="manage-exam">Update</button></td>
                            <td><button class="manage-exam">Delete</button></td>
                          </tr>
                          <tr>
                            <td>Computer Science</td>
                            <td>Quiz</td>
                            <td>Completed</td>
                            <td>-</td>
                            <td><button class="manage-exam">Update</button></td>
                            <td><button class="manage-exam">Delete</button></td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  <!-- Question Bank -->
                  <div class="section" id="question-bank" style="display: none;">
                    <h3>Questions Bank</h3>
                    <div class="exam-table-container">
                      <table class="exam-table">
                        <thead>
                          <tr>
                          	<th>Question Bank Number</th>
                            <th>Module</th>
                            <th>Manage</th>
                            <th>Delete</th>
                          </tr>
                        </thead>
                        <tbody>
                        	<c:forEach var="qbank" items="${AllModules}">
	                          <tr>
	                          	<td>${qbank.q_banknum}</td>
	                            <td>${qbank.module}</td>
	                            <td>
								  <form action="getQuestionServlet" method="get">
									  <input type="hidden" name="q_banknum" value="${qbank.q_banknum}">
									  <input type="hidden" name="targetSection" value="question-bank-question">
									  <button class="manage-exam" type="submit">Manage</button>
								</form>
								</td>
 	                            <td>
 	                            	<form action = "deleteModuleServlet" method = "post">
 	                            		<input type = "hidden" name = "q_banknum" value ="${qbank.q_banknum}">
 	                            		<input type = "hidden" name="username" value = "<%=teacher.getId() %>">
 	                            		<button class="manage-exam" type="submit">Delete</button>
 	                            	</form>
 	                            </td>
	                          </tr>
                          	</c:forEach>
                        </tbody>
                      </table>
                      <button class="add-module" onclick="openModulePopup()">Add a module</button>
                    </div>
                  </div>

                  <!--Add Module -->
                  <div id="modulePopup" class="q_form" style="display: none;">
                    <div class="form-content">
                      <span class="close-popup" onclick="closeModulePopup()">&times;</span>
                      <h2>Add Module</h2>
                      <form id="moduleForm" action="insertQbankModule" method="POST">
                      	<input type = "hidden" name="username" value = "<%=teacher.getId() %>">
                        <label for="qbnum">Question Bank number (Ex : QB001):</label>
                        <input type="text" id="q_banknum" name="q_banknum" required>
                        <label for="moduleName">Module Name:</label>
                        <input type="text" id="moduleName" name="module" required>
                        <br><br>
                        <button type="submit" class="submit-btn">Submit</button>
                      </form>
                    </div>
                  </div>

                  <!-- Question Table -->
                  <div class="section" id="question-bank-question">
                  <h3>Question Bank : ${param.q_banknum}</h3>
                    <h3>Questions</h3>
                    <div class="exam-table-container">
                      <table class="exam-table">
                        <thead>
                          <tr>
                            <th>Question</th>
                            <th>View</th>
                            <th>Update</th>
                            <th>Delete</th>
                          </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="qs" items="${q}">
                          <tr>
                            <td>${qs.question}</td>
                            <td>
							    <button class="view-question" 
							           	data-question-id="${qs.q_num}"
							            data-question-text="${qs.question}">
							        View
							    </button>
							</td>
                            <td>
							    <form action="UpdateQuestionServlet" method="get">
							        <input type="hidden" name="q_num" value="${qs.q_num}">
							        <input type="hidden" name="q_banknum" value="${qs.q_banknum}">
							        <button type="submit" class="update-question">Update</button>
							    </form>
							</td>
                            <td>
                            	<form action = "DeleteQuestionServlet" method = "post">
	                            	<input type = "hidden" name = "q_num" value = "${qs.q_num}">
	                            	<input type="hidden" name="q_banknum" value="${qs.q_banknum}">
	                            	<button class="delete-question">Delete</button>
                            	</form>
                            </td>
                          </tr>
                         </c:forEach>
                        </tbody>
                      </table>
                      
                      	<button onclick="window.location.href='insertQuestionForm.jsp?q_banknum=${param.q_banknum}'"  class="open-popup-btn">
    						Add Question
						</button>    
        				<button class="manage-exam" onclick="history.back()">Back</button>  
                     
                    </div>
                  </div>

                  <!-- View question -->
                  <div id="viewQuestionPopup" class="q_form" style="display: none;">
                    <div class="form-content">
                      <span class="close-popup" onclick="closeViewQuestionPopup()">&times;</span>
                      <h2>View Question</h2>
                      <div id="viewQuestionContent">
                        <p><strong>Question:</strong> <span id="viewQText"></span></p>
                        <ul id="viewAnswersList"></ul>
                      </div>
                    </div>
                  </div>

                  <!-- Update section -->
                  <div id="updatePopup" class="q_form" style="display: none;">
                    <div class="form-content">
                      <span class="close-popup" onclick="closeUpdatePopup()">&times;</span>
                      <h2>Update Module/Exam</h2>
                  
                      <form id="updateForm">
                        <label for="moduleName">Module Name:</label>
                        <input type="text" id="moduleName" name="moduleName" required /><br><br>
                  
                        <label for="examType">Exam Type:</label>
                        <select id="examType" name="examType">
                          <option value="midterm">Midterm</option>
                          <option value="final">Final</option>
                          <option value="quiz">Quiz</option>
                        </select><br><br>
                  
                        <label for="status">Status:</label>
                        <select id="status" name="status">
                          <option value="published">Published</option>
                          <option value="pending">Pending</option>
                          <option value="completed">Completed</option>
                        </select><br><br>
                  
                        <button type="submit" class="submit-btn">Submit</button>
                      </form>
                    </div>
                  </div>

                  <!-- Change Password -->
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
  
  	<%@ include file = "WEB-INF/includes/_bottom.jsp" %>
    <script>
        
        const items = document.querySelectorAll('.navigation ul li');
      
        items.forEach(item => {
          item.addEventListener('click', () => {
            items.forEach(i => i.classList.remove('active'));
            item.classList.add('active');
          });
        });
    
        const now = new Date();
        const day = String(now.getDate()).padStart(2, '0');
        const month = String(now.getMonth() + 1).padStart(2, '0');
        const year = now.getFullYear();
        const weekday = now.toLocaleDateString('en-US', { weekday: 'long' });
    
        document.getElementById('dateTop').textContent = `${day}.${month}`;
        document.getElementById('dateBottom').textContent = `${year} ${weekday.toLowerCase()}`;
         
        
    </script>
</body>
</html>