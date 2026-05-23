<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
  <title>Quizello</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      height: 100vh;
      background-color: #FBF8F3;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .role-container {
      display: flex;
      gap: 40px;
      justify-content: center;
      align-items: center;
      padding: 40px;
    }

    .role-box {
      background-color: white;
      border-radius: 20px;
      border: 2px solid #fcc277;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      width: 300px;
      text-align: center;
      cursor: pointer;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .role-box:hover {
      transform: translateY(-10px);
      box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
    }

    .role-image {
      width: 100%;
      height: 180px;
      object-fit: cover;
      border-top-left-radius: 18px;
      border-top-right-radius: 18px;
    }

    .role-title {
      font-size: 24px;
      color: #2c3848;
      padding: 20px;
      font-weight: bold;
    }
  </style>
</head>
<body>

  <div class="role-container">
    <div class="role-box" onclick="location.href='studentlogin.jsp'">
      <img src="Images/Student stress-bro (1).png" alt="Student" class="role-image" />
      <div class="role-title">I'm a Student</div>
    </div>

    <div class="role-box" onclick="location.href='teacherlogin.jsp'">
      <img src="Images/Teacher-pana (1).png" alt="Teacher" class="role-image" />
      <div class="role-title">I'm a Teacher</div>
    </div>
  </div>

</body>
</html>
