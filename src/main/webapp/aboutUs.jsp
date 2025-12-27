<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title> About-Quizello</title>
        <link rel="stylesheet" href="CSS/aboutUs.css">
        <link rel="stylesheet" href="CSS/home.css">
        <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    </head>
    <body>
        <header>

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
            <div class="container">
                <div class="layer">
                    <h1> We have a voice to make solution that truly fit real <br>teaching..</h1>
                    <div class="underline"></div>
                    <br>
                    <p>
                        At quizello, We are devoted to providing best and user-friendly experience about <br>
                        how to work with online examination system.
                    </p>
                </div>

                <div class="pic">
                    <img src="Images/teacher.jpg" alt="Picture" class="t-image">

                </div>
            </div>
        </header>

        <br>
        <br>
        <div class="who">
            <div class="Picture">
                <img src="Images/Quizello.jpg" alt="Pic" class="q-image">
            </div>
            <div class="shaded-patch">
                <img src="Images/shape.svg" alt="decorative" class="dec-shape">
            </div>     
            <div class="we">
                <h2>Who we are ??</h2><br>
                <p>
                    We are a team collection of developers and inovators who commited to creating meaningful learning and teaching experiences with new technologies and tools.<br>
                    We always try construct the better enviroment for teachers and students except any interrupt.<br>
                    We ensure in this innovation helps to reduce the paper cost and save your valuable time.
                </p>
            </div>
               
        </div>
        <br>
        <br>
        <div class="orangeLine"></div><br>
        <div class="about">
            <div class="mission">
                <div class="mis-gif">
                    <h2>Our Mission</h2>
                    <img src="Images/rocket.gif" alt="r-img" class="rocket">
                </div>
                <p>
                    With our user-friendly resources abd interactive tests, which are advantageous to both
                    teachers and students, we are making learning enjoyable, immediate and accessible.
                </p>

            </div>
            <div class="goal">
                <div class="goal-gif">
                     <h2>Our Goals</h2>
                     <img src="Images/target.gif" alt="t-img" class="target"> 
                </div>  
                <p>
                    <ul> 
                        <li>Deliver user-friendly environment.</li>
                        <li>Encourage a variety of learning methods with imaginative content.</li>
                        <li>Create a link between the demands of the classroom and contemporary technologies.</li>
                        <li>Continue to change in response to genuine input from educators and learners.</li>
                    </ul>
                </p>
            </div>
        </div>
        
        <div class="animated">
            <iframe src="Images/webinar-animate.svg" frameborder="0"></iframe>
        </div>
        <br>
        <div class="Line"></div><br>

        <div class="contact">
            <div class="shape-patch">
                <img src="Images/blob-haikei.svg" alt="haikei" class="haikei-shape">
            </div>
            <div class="us">
                <h2>Want to getting touch!!</h2>
                <p>
                    If you have any technical issues regarding thr site or other issues.<br>
                    <b>We have always responsible of your issues.<br>
                    Please Contact US</b>
                    <div class="email">
                        <img src="Images/message.gif" alt="icon" class="message-gif">
                        <a href= "mailto:quizello@gmail.com" class="email-text">quizello@gmail.com</a>
                    </div>    
                </p> 
            </div>    
            
        </div><br>
        
        
        <%@ include file="WEB-INF/includes/_footer.jsp" %>
        
        <script src="script.js"></script>
    </body>
</html>