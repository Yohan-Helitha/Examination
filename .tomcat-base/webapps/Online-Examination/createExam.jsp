<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
    
    <%@ page import="java.sql.*, com.crud.util.DBConnection, java.util.List, com.crud.Model.Teacher_Module, java.util.ArrayList" %>
    
    <%
    int id = teacher.getId();
	
    String qbNum = "", username = "", module = "";
    Teacher_Module tm = new Teacher_Module();
    
    List<Teacher_Module> questionBanks = new ArrayList<>(); 
    
    if(id != 0){
    	Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user_qbank_module WHERE username = ?");
        
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        
        while(rs.next()){
        	qbNum = rs.getString("q_banknum");
        	username = rs.getString("username");
        	module = rs.getString("module");
        	
        	tm = new Teacher_Module(qbNum, username, module);
        	
        	questionBanks.add(tm);
        }
    }
    
    request.setAttribute("questionBanks", questionBanks);
%>
    
    
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Exam</title>
    <link rel="stylesheet" href="CSS/createExam.css">
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body>

	<% String message = request.getParameter("message"); %>
	<% if (message != null) { %>
	    <p style="red: green;"><%= message %></p>
	<% } %>
	
	

    <div class="container">

        <div class="topic">
            <h1>Exam Details</h1>
            <img src="Images/list.png" alt="">
        </div>
        

        <div class="form-container">

            <form action="ExamServlet" method="post">
            
            	<% if (teacher != null) { %>
            	
            		<input type="hidden" name="tId" value="<%= teacher.getId() %>">

            	<% } %>

                <div class="code">
                    <div class="first-set">
                        <span>Subject Code : </span>
                        <input type="text" placeholder="Subject code" name = "code" required>
                    </div>

                    <div class="sec-set">
                        <span>Subject name : </span>
                        <input type="text" placeholder="Subject Name" name = "name" required>
                    </div>
                </div>

                <div class="time">
                    <div class="first-set">
                        <span>Start Time : </span>
                        <input type="time" name = "stime" required>
                    </div>

                    <div class="sec-set">
                        <span>Duration : </span>
                        <input type="text" name = "etime" required>
                    </div>
                </div>

                <div class="pwd">
                    <span>Quiz Password : </span>

                    <div class="rand">
                        <input type="text" id="passwordField"  name = "pass" required>
                        <button type="button" onclick="generatePassword()">Generate</button>
                    </div>
                </div>
                
                <div class="question-bank">
				    <span>Select Question Bank :</span>
				    <select name="qbank" required>
				        <option value="">Select</option>
				        <c:forEach var="qb" items="${questionBanks}">
				            <option value="${qb.q_banknum}">${qb.q_banknum}</option>
				        </c:forEach>
				    </select>
				</div>
				
				<!-- Navigation Options -->
				<div class="navigation-options">
				    <span>Navigation Options:</span>
				    <select name="navigation" required>
				    	<option value="">Select</option>
				    	<option value="allowed">Allowed</option>
				    	<option value="notAllowed">Not Allowed</option>
				    </select>
				</div>

                <div class="instruction">
                    <span>Exam instruction : </span>
                    <textarea placeholder="Enter exam instructions here..." name = "ins" required></textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-submit" name = "submit">Submit</button>
                    <button type="button" class="btn-cancel" onclick = "location.href = 'teacher.jsp'">Cancel</button>
                </div>
            </form>
        </div>

    </div>
    
    <script>
        function generatePassword() {
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#*';
            let password = '';
            for (let i = 0; i < 8; i++) {
                password += chars.charAt(Math.floor(Math.random() * chars.length));
            }

            document.getElementById('passwordField').value = password;
            }
    </script>
</body>
</html>