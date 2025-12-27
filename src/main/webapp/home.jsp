<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	
	
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Quizello</title>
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

    <!-- header section ends -->
    
      <!-- <a href="https://storyset.com/people">People illustrations by Storyset</a> -->

    <div class="hero-content">
        <div class="text-section">
            <h1 class="hero-title">Revolutionize Your Exams with Quizello</h1>
            <p class="hero-description">
                Create, manage, and analyze online exams effortlessly. Quizello makes assessments faster, smarter, and stress-free for both educators and learners.
            </p>
            <% 
            	if(student != null) { 
            %>
            
            	<a href="StudenProfile.jsp#personal-info" class="hero-btn">Get Started</a>
            	
            <% 
		        }else if (teacher != null) { 
    		%>
    			<a href="TeacherProfile.jsp#personal-info" class="hero-btn">Get Started</a>	
            
            <% 
            	}  else { 
            	
            %>
            	<a href="role.jsp" class="hero-btn">Get Started</a>
            
            <%
            	}
            %>
        </div>
        <iframe src="Images/online-test-animate.svg" class="responsive-svg"></iframe>
    </div>
</section>
    <div class="feature" style="margin-bottom: 20px;">
      <div class="intro">
        <h1>Build and Manage Secure Exams with Ease</h1>
        <h4>Administer your exams using our modern and simplified process.</h4>
      </div>
    </div>
      
    <div class="icons">
      <!-- First Row (3 items) -->
      <div class="icon-row">
        <div class="icon-item">
          <img src="Images/click.gif" alt="Create Exam Icon">
          <p>Create your exam with one click from anywhere in the world.</p>
        </div>
        <div class="icon-item">
          <img src="Images/upload-file.gif" alt="Upload Questions Icon">
          <p>No need to worry about entering each question manually. Just upload your file.</p>
        </div>
        <div class="icon-item">
          <img src="Images/checklist.gif" alt="Answer Sheet Icon">
          <p>Create custom answer sheets and allocate marks to each question.</p>
        </div>
      </div>
    
      <!-- Second Row (2 items) -->
      <div class="icon-row">
        <div class="icon-item">
          <img src="Images/brain.gif" alt="Automated Marking Icon">
          <p>Tired of manual marking? Our system automates it for you.</p>
        </div>
        <div class="icon-item">
          <img src="Images/shield.gif" alt="Security Icon">
          <p>Smart cheating? Not with us. We provide strong exam security.</p>
        </div>
      </div>
    </div>
  
  <section class="trusted-section">
    <h2>Trusted by over <strong>10,000</strong> teachers across the Sri Lanka</h2>
  
    <div class="trusted-stats">
      <div class="stat">
        <h3>500+</h3>
        <p>Schools</p>
      </div>

      <div class="divider"></div>

      <div class="stat">
        <h3>10+</h3>
        <p>Universities</p>
      </div>

      <div class="divider"></div>

      <div class="stat">
        <h3>50,000</h3>
        <p>Exams started</p>
      </div>
    </div>
  </section>
  
  <section class="customer-stories">
    <h2>Customer stories</h2>
    <div class="stories">
      <div class="story">
        <img src="Images/slii-logo-2.png" alt="SLIIT Logo" class="s-logo">
        <h3>SLIIT</h3>
        <p>SLIIT adopted our platform to digitize exams across multiple faculties. 
        The system helped streamline invigilation and offered real-time monitoring, making assessments more reliable and scalable.</p>
      </div>
      <div class="story">
        <img src="Images/Uni_emblem.jpg" alt="University of Moratuwa Logo" class="s-logo">
        <h3>University of Moratuwa</h3>
        <p>Known for its engineering excellence, the University of Moratuwa integrated 
        our solution to provide adaptive online testing. The flexible structure supported both practical and theoretical evaluations effectively.</p>
      </div>
    </div>
    <button class="all-stories-btn">All customer stories</button>
  </section>
  
  <%@ include file="WEB-INF/includes/_footer.jsp" %>

<script src="script.js"></script>


</body>
</html>
