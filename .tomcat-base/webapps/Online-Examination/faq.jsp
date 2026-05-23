<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Frequently Asked Questions</title>
    <link rel="stylesheet" href="CSS/faq.css">
    <link rel="stylesheet" href="CSS/home.css">
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
  
</head>
<body>
 
    <section class="hero-section">

    <!-- header section starts -->
    <img src="Images/quizello.png" alt="Quizelo Logo" class="logo">

    <!-- logo + nav + login/signup buttons -->
    <%@ include file = "WEB-INF/includes/_header.jsp" %>

    <!-- SVG curve -->
    <div class="wave-container">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320">
        <path fill="#fcc277" fill-opacity="1" 
        d="M0,288L120,256C240,224,480,160,720,160C960,160,1200,224,1320,256L1440,288L1440,0L1320,0C1200,0,960,0,720,0C480,0,240,0,120,0L0,0Z"
        transform="translate(0, 30)">
        </path>
        <path fill="#2C3848" fill-opacity="1" 
        d="M0,288L120,256C240,224,480,160,720,160C960,160,1200,224,1320,256L1440,288L1440,0L1320,0C1200,0,960,0,720,0C480,0,240,0,120,0L0,0Z">
        </path>
      </svg>
    </div>

    <!--FAQ content-->
    <div class ="faq">
        <h1> Frequently Asked Questions<br><br></h1>
        <p2> Us "QUIZELLO" Frequently Asked Questions
            Please read these through carefully as you may find your question answered here. If you have
            a specific question that is not covered in this information, please e-mail quizello.contatct@gmail.com<br><br></p2>
        
        <div class = "faq-section-1"> 
            <h2>General Questions<br></h2>
            <p1>I can't log into my account. What should I do?<br></p1>
            <p2>First, check your email and password. If you're still having trouble, try using the "Forgot Password" option or contact support.<br></p2>
        
            <p1>My quiz didn’t load properly. How can I fix it?<br></p1>
            <p2>Try refreshing the page or checking your internet connection. You can also try using a different browser like Chrome or Firefox.<br></p2>

            <p1>Can I retake a quiz I’ve already finished?<br></p1>
            <p2>Yes, most quizzes can be retaken unless limited by the quiz creator. Check the quiz rules before starting.<br></p2>

            <p1>Why is my result not showing?<br></p1>
            <p2>Sometimes results take a few seconds to appear. If it still doesn’t load, refresh the page or check your "My Results" section.<br></p2>
        </div>
        <div class = "faq-section-2">
            <h2>Questions about submitting answers<br></h2>
        
            <p1>Can I change my answer after submitting it?<br></p1>
            <p2>No. Once you click “Submit,” your answer is final and cannot be changed.<br></p2>

            <p1>What happens if I forget to click the submit button?<br></p1>
            <p2>If you don’t submit your answer, it won’t be counted. Make sure to always click “Submit” before moving to the next question.<br></p2>

            <p1>Is there a time limit to submit answers?<br></p1>
            <p2>Yes. Each quiz or test may have a time limit. If the time runs out, any unsubmitted answers may not be saved.<br></p2>

            <p1>Will I see if my answer is right or wrong after submitting?<br></p1>
            <p2>It depends on the quiz settings. Some quizzes show correct answers right away, while others show results at the end.<br></p2>
        </div>
        <div class = "faq-section-3">
            <h2>Questions about results<br></h2>

            <p1>When will I see my quiz results?<br></p1>
            <p2>You will see your results immediately after completing and submitting the quiz, unless the quiz is set to show results later.<br></p2>

            <p1>Where can I view my past results?<br></p1>
            <p2>You can find all your previous quiz results in the “My Results” or “History” section on your dashboard.<br></p2>

            <p1>What should I do if I think my result is wrong?<br></p1>
            <p2>If you believe there’s a mistake, please contact support or your instructor with your quiz details.<br></p2>
        </div>
        <div class = "faq-section-4">
            <h2>Specific questions</h2>
            <p1>I’m an overseas candidate. Will I have to take my examination at an unusual time?<br></p1>
            <p2>Examinations will be held at the same time across the world in line with GMT so if you are
             based overseas then your examination will take place at the equivalent time. Examinations
             will generally be held between 8:30am and 6pm GMT.</p2>
        </div>
    </div>

    <!--footer-->
    <%@ include file="WEB-INF/includes/_footer.jsp" %>
    
    </section>

    <script src="script.js"></script>

    <!--drop down boxes-->
    <script>
      window.onload = function () {
        var sections = document.querySelectorAll(".faq div");
    
        for (var i = 0; i < sections.length; i++) {
          var heading = sections[i].querySelector("h2");
    
          heading.style.cursor = "pointer";
    
          heading.onclick = function () {
            var content = this.parentElement.children;
    
            for (var j = 1; j < content.length; j++) {
              if (content[j].style.display === "none" || content[j].style.display === "") {
                content[j].style.display = "block";
              } else {
                content[j].style.display = "none";
              }
            }
          };
    
          // Hide details but Showing heading
          var items = sections[i].children;
          for (var k = 1; k < items.length; k++) {
            items[k].style.display = "none";
          }
        }
      };
    </script>
    
    
    
    </body>
    </html>
    