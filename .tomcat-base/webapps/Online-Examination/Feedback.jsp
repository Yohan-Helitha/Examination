<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback - Online Exam Platform</title>
    <link rel="stylesheet" href="CSS/Feedback.css">
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    <link rel="stylesheet" href="CSS/home.css">
    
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

        <section class="customer-stories">
            <h2>User feedbacks</h2>
            <div class="stories">
                <div class="story">
                  <h3>Ayesha Rahman - Student</h3>
                  <p>"Using this online exam platform has made taking tests a lot less stressful. I can clearly see when my exams are 
                    scheduled, and the timer and progress indicators help me stay on track. I especially like how I can review my 
                    answers before submitting. Sometimes, I wish there was a feature to practice with demo tests, but overall, it's 
                    user-friendly and works smoothly on my laptop and phone."</p>
                </div>
                <div class="story">
                  <h3>Mrs. Priya Menon - Teacher</h3>
                  <p>"This platform has become an essential tool for managing my classes. Creating and scheduling exams is 
                    straightforward, and the question editor allows for a wide variety of formats. I particularly appreciate the live 
                    monitoring feature, which helps ensure academic honesty. Grading is also much faster now. I’d love to see more 
                    advanced analytics in future updates, but even as it stands, it has saved me countless hours."</p>
                </div>
            </div>
            <div class="stories">
                <div class="story">
                  <h3> Jane Miller – Student</h3>
                  <p>"At first, I was nervous about taking exams online, but this system made the experience simple and secure. The layout 
                    is clean and everything loads quickly. I like that I can receive feedback from my teacher right inside the platform. 
                    One small issue I faced was with internet connectivity—maybe a better auto-save feature could help in that situation."</p>
                </div>
                <div class="story">
                  <h3> Ravi Kumar – Student</h3>
                  <p>"I found the platform very easy to use. All my exams were listed in one place, and I appreciated the countdown timer 
                    during the test. Submitting answers was straightforward, and I liked being able to review my responses before final 
                    submission. It made online testing feel organized and less overwhelming."</p>
                </div>
            </div>
            <div class="stories">
                <div class="story">
                  <h3>Daniel Kim – Student</h3>
                  <p>"The platform worked smoothly on my phone and laptop, which was really convenient. I liked how the interface was 
                    clean and distraction-free. I do think it would be helpful to have a small chat or help feature in case something 
                    goes wrong during an exam."</p>
                </div>
                <div class="story">
                  <h3>Mr. James Walters - Teacher</h3>
                  <p>"I especially like the flexibility of question formats—multiple choice, short answer, even file uploads. 
                    The live monitoring feature gives me peace of mind during high-stakes tests. It would be great to add more analytics, 
                    but overall, it’s an excellent system."</p>
                </div>
            </div>

            <p class="para">"We value your opinion! Please take a moment to share your feedback with us."</p>
            
            <a class="submit-btn" href="feedbackForm.jsp">Submit Your Feedback</a>

        </section>

    <%@ include file="WEB-INF/includes/_footer.jsp" %>
      
    </section>
    <script src="script.js"></script>
</body>
</html>