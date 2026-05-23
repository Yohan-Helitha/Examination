<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Question</title>
<link rel="stylesheet" href="CSS/Form.css">
<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>
<div class="q_form-container">
    <h1>Add Question</h1>
    
    <form action="InsertQuestionServlet" method="post" class="q_form-group">
        <!-- Hidden field for question bank number -->
        <input type="hidden" name="q_banknum" value="${param.q_banknum}">
        
        <div class="q_form-group">
            <label for="question">Question:</label>
            <input type="text" id="question" name="question" required>
        </div>
        
        <h3>Answers:</h3>
        
        <div class="answer-option">
            <input type="radio" name="correctAnswer" value="1" required>
            <label>Answer 1:</label>
            <input type="text" name="answer1" required>
        </div>
        
        <div class="answer-option">
            <input type="radio" name="correctAnswer" value="2">
            <label>Answer 2:</label>
            <input type="text" name="answer2" required>
        </div>
        
        <div class="answer-option">
            <input type="radio" name="correctAnswer" value="3">
            <label>Answer 3:</label>
            <input type="text" name="answer3" required>
        </div>
        
        <div class="answer-option">
            <input type="radio" name="correctAnswer" value="4">
            <label>Answer 4:</label>
            <input type="text" name="answer4" required>
        </div>
        
        <button type="submit" class="q_submit-btn">Submit Question</button>
    </form>
</div>
</body>
</html>