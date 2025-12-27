<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
<%
    int correctAnswers = (int) request.getAttribute("correctAnswers");
    int totalQuestions = (int) request.getAttribute("totalQuestions");

    int score = (int) ((double) correctAnswers * 100 / totalQuestions);
%>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Result - Quizello</title>
    <link rel="stylesheet" href="CSS/result.css" />
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .result-container {
            background: #fff;
            padding: 50px;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            width: 450px;
            text-align: center;
        }

        .result-container h1 {
            font-size: 28px;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .result-container p {
            font-size: 18px;
            margin: 10px 0;
            color: #2c3848;
        }

        .result-container .score {
            font-size: 22px;
            font-weight: bold;
            color: #fcc277;
            margin-top: 20px;
            margin-bottom:50px;
        }

        .back-btn {
            margin-top: 50px;
            padding: 10px 20px;
            background-color: #2c3848;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
        }
    </style>
</head>
<body>

    <div class="result-container">
        <h1>Exam Result</h1>
        <p><strong>Student ID:</strong> ${studentId}</p>
        <p><strong>Exam ID:</strong> ${examId}</p>
        <p><strong>Total Questions:</strong> ${totalQuestions}</p>
        <p><strong>Correct Answers:</strong> ${correctAnswers}</p>

        <div class="score">
            Your Score: <%=score %>%
        </div>

        <a href="studentExam.jsp" class="back-btn">Back to Dashboard</a>
    </div>

</body>
</html>
