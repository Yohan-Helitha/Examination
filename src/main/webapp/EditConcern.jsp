<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
    
    <%@ page import="java.sql.*, com.crud.util.DBConnection" %>
    
    <%
   
    	String id = request.getParameter("id");
    	String name = "", email ="",quizname="", module ="", date="", reason="", temail ="";
    	
    	if(id != null) {
    		
    		Connection con = DBConnection.getConnection();
    		String sql = "select * from request where id = ?";
    		
    		PreparedStatement stmt = con.prepareStatement(sql);
    		
    		stmt.setInt(1,Integer.parseInt(id));
    		
    		ResultSet rs = stmt.executeQuery();
    		
    		if(rs.next()) {
    			
    			name=rs.getString("name");
    			email= rs.getString("email");
    			quizname = rs.getString("quizname");
    			module = rs.getString("module");
    			date = rs.getString("date");
    			reason = rs.getString("reason");
    			temail = rs.getString("temail");
    			
    		}
    		rs.close();
    		stmt.close();
    		con.close();
    		
    	}
    	
    %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Re-correction-Quizello</title>
        <link rel="stylesheet" href="CSS/re-correction.css">
        <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    </head>
    <body>
        <header></header>
        <form action="Request" method="post">
            <div class="request">
                <div class="detail">
                    <h2><b>Request Re-correction</b></h2>
                    <div class="bar">
                        <div class="Name">
                        	<input type="hidden" name="stId" value="<%=student.getId() %>">
                        	<input type="hidden" name="id" value="<%=id%>">
                            <label for="name">Your Name :</label><br><br>
                            <input type="text" id="you" name="name" placeholder="Enter your name" value="<%=name%>"required><br><br>
                        </div>
                        <div class="Email">
                            <label for="email">Email : </label><br><br>
                            <input type="email" id="email" name="info" placeholder="Enter your email" value="<%=email%>"required><br><br>
                        </div>
                        <div class="temail">
                        	<label for="email">Teacher Email :</label><br><br>
                            <input type="email" id="temail" name="tinfo" placeholder="Enter teacher email" value="<%=temail %>" required><br><br>
                        </div>
                        <div class="Quiz">
                            <label for="quiz">Quiz Name :</label><br><br>
                            <input type="text" id="Q-name" name="quiz" placeholder="Enter the quiz name" value="<%=quizname%>"required><br><br>
                        </div> 
                        <div class="module">
                            <label for="code">Module code :</label><br><br>
                            <input type="text" id="M-code" name="code" placeholder="Enter the corret module code" value="<%=module%>" required><br><br>
                        </div>
                        <div class="Date">
                            <label for="date">Date of Attempt :</label><br><br>
                            <input type="date" id="attempt" name="date" placeholder="Enter the attempt date" value="<%=date%>"required><br><br>
                        </div>
                        <div class="Info">
                            <label for="info">Reason :</label><br><br>
                            <textarea id="reason" name="reason" rows="6" cols="30" placeholder="Explain your concerns..."><%=reason%></textarea><br><br>
                        </div>
                        <div class="ensure">
                            <button type="submit"><b>Submit</b></button>
                        </div>
                    </div>
                </div>
            </div>
        
        </form>
    </body>
</html>