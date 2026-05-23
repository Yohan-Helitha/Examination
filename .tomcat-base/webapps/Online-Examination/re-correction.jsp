<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Re-correction-Quizello</title>
        <link rel="stylesheet" href="CSS/re-correction.css">
        <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
        
        <script>
        
        	function validateForm(){
        		
        		var email = document.getElementById("email").value;
        		var reason = document.getElementById("reason").value;
        		
        		var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+s/;
        		
        		if(!emailPattern.test(email)){
        			
        			alert("Please enter the valid email.");
        			return false;
        		}
        		
        		if(reason.length > 50){
        			
        			alert("Text cannot be more than 50 characters.")
        		}
        		
        		return true;
        		
        	}
        	
        	window.onload = function(){
        		
        		const params = new URLSearchParams(window.location.search);
        		const message = params.get("message");
        		
        		if(message){
        			
        			alert(message);
        		}
        	}
        
        </script>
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
                            <label for="name">Your Name :</label><br><br>
                            <input type="text" id="you" name="name" placeholder="Enter your name" required><br><br>
                        </div>
                        <div class="Email">
                            <label for="email">Email :</label><br><br>
                            <input type="email" id="email" name="info" placeholder="Enter your email" required><br><br>
                        </div>
                        <div class="temail">
                        	<label for="email">Teacher Email :</label><br><br>
                            <input type="email" id="temail" name="tinfo" placeholder="Enter teacher email" required><br><br>
                        </div>
                        <div class="Quiz">
                            <label for="quiz">Quiz Name :</label><br><br>
                            <input type="text" id="Q-name" name="quiz" placeholder="Enter the quiz name" required><br><br>
                        </div> 
                        <div class="module">
                            <label for="code">Module code :</label><br><br>
                            <input type="text" id="M-code" name="code" placeholder="Enter the corret module code" required><br><br>
                        </div>
                        <div class="Date">
                            <label for="date">Date of Attempt :</label><br><br>
                            <input type="date" id="attempt" name="date" placeholder="Enter the attempt date" required><br><br>
                        </div>
                        <div class="Info">
                            <label for="info">Reason :</label><br><br>
                            <textarea id="reason" name="reason" rows="6" cols="30" placeholder="Explain your concerns..."></textarea><br><br>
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