<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback - Online Exam Platform</title>
    <link rel="stylesheet" href="CSS/feedbackForm.css">
    <link rel="stylesheet" href="CSS/home.css">
    <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>

<body>

    <section class="hero-section">



        <!-- header section starts -->
        <img src="Images/quizello.png" alt="Quizelo Logo" class="logo">
    
        <!-- logo + nav + login/signup buttons -->
        <div class="nav"> 
          <div class="navigation">
            <nav>
              <ul>
                <li><span style="cursor:pointer;" onclick="window.location.href='Home.html'">Home</span></li>
                <li><span style="cursor:pointer;" onclick="window.location.href='feedback.html'">Feedback</span></li>
                <li><span>FAQ</span></li>
                <li><span>About US</span></li>
              </ul>
            </nav>
          </div>
    
          <div class="log">
            <button class="login-btn"><a href="#">Login</a></button>
            <button class="signup-btn"><a href="#">Sign Up</a></button>
          </div>
        </div>
    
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
        <h2>Submit Feedback</h2>

        <form action="/submit-feedback" method="POST" enctype="multipart/form-data">
            
            <label for="name">Name (optional):</label><br>
            <input type="text" id="name" name="name"><br><br>

            <label for="email">Email Address:</label><br>
            <input type="email" id="email" name="email" required><br><br>

            <label for="role">Your Role:</label><br>
            <select id="role" name="role" required>
                <option value="">-- Select Role --</option>
                <option value="student">Student</option>
                <option value="instructor">Instructor</option>
                <option value="admin">Admin</option>
            </select><br><br>

            <label for="type">Feedback Type:</label><br>
            <select id="type" name="type" required>
                <option value="">-- Select Type --</option>
                <option value="bug">Bug Report</option>
                <option value="feature">Feature Request</option>
                <option value="general">General Comment</option>
                <option value="complaint">Complaint</option>
            </select><br><br>

            <label for="message">Message:</label><br>
            <textarea id="message" name="message" rows="6" cols="50" required></textarea><br><br>

            <label for="screenshot">Attach file (optional):</label><br>
            <input type="file" id="screenshot" name="screenshot" accept="image/*"><br><br>

            <button class="fdbtn" type="submit">Submit Feedback</button>
        </form>
    </div>


    <footer class="footer">
        <div class="footer-content">
          <div class="date-container">
            <div class="date-top" id="dateTop">20.04</div>
            <div class="date-bottom" id="dateBottom">2025 sunday</div>
          </div>
          <div class="bar"></div>
          <div class="footer-links">
            <ul>
              <li><span><a href="#">Home</a></span></li>
              <li><span><a href="#">Feedback</a></span></li>
              <li><span><a href="#">FAQ</a></span></li>
              <li><span><a href="#">About US</a></span></li>
            </ul>
          </div>
          <div class="footer-bottom">
            © 2025 ExamEase. Empowering Education Digitally.
          </div>
        </div>
    </footer>
</section>
<script>
  const items = document.querySelectorAll('.navigation ul li');

  items.forEach(item => {
    item.addEventListener('click', () => {
      items.forEach(i => i.classList.remove('active')); // Remove from all
      item.classList.add('active');                     // Add to clicked one
    });
  });

  const now = new Date();
  const day = String(now.getDate()).padStart(2, '0');
  const month = String(now.getMonth() + 1).padStart(2, '0');
  const year = now.getFullYear();
  const weekday = now.toLocaleDateString('en-US', { weekday: 'long' });

  document.getElementById('dateTop').textContent = `${day}.${month}`;
  document.getElementById('dateBottom').textContent = `${year} ${weekday.toLowerCase()}`;
</script>
</body>
</html>