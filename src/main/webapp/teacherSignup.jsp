<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Quizello - Teacher Sign Up</title>
  <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      position: relative;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background-image: url('Images/pexels-fauxels-3183190.jpg');
      background-repeat: no-repeat;
      background-position: center;
      background-size: cover;
      overflow: hidden;
    }

    .background-overlay {
      position: absolute;
      top: 0;
      left: 0;
      height: 100%;
      width: 100%;
      background-color: rgba(0, 0, 0, 0.4);
      z-index: 0;
    }

    .signup-container {
      position: relative;
      z-index: 1;
      background: rgba(255, 255, 255, 0.35);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      border-radius: 20px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      padding: 40px;
      width: 620px;
      text-align: center;
      border: 1px solid rgba(255, 255, 255, 0.3);
    }

    .signup-container h2 {
      color: #2c3848;
      margin-bottom: 25px;
    }

    form {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    .row {
      display: flex;
      gap: 20px;
    }

    .row input {
      flex: 1;
    }

    .input-field {
      background-color: #3a4759;
      color: white;
      border: none;
      border-radius: 25px;
      padding: 14px 20px;
      font-size: 16px;
      transition: background-color 0.3s ease;
    }

    .input-field:focus {
      background-color: #4d5c6f;
      outline: none;
    }

    .input-field::placeholder {
      color: white;
      opacity: 1;
    }

    .signup-btn {
      background-color: #fcc277;
      color: #2c3848;
      border: none;
      border-radius: 25px;
      padding: 12px 20px;
      font-weight: bold;
      cursor: pointer;
      font-size: 16px;
      transition: background-color 0.3s ease;
    }

    .signup-btn:hover {
      background-color: #fbb14a;
    }

    .divider {
      margin-top: 15px;
      padding: 1px;
      background-color: #2c3848;
    }

    .bottom-text {
      margin-top: 10px;
      color: #fcc277;
    }

    .bottom-text a {
      color: #2c3848;
      text-decoration: none;
      font-weight: bold;
    }

    .bottom-text a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

  <div class="background-overlay"></div>

  <div class="signup-container">
    <h2>TEACHER SIGN UP</h2>

    <form action="TeacherSignupServlet" method="post">
      <div class="row">
        <input type="text" class="input-field" placeholder="First Name" name = "fname" required />
        <input type="text" class="input-field" placeholder="Last Name" name = "lname" required />
      </div>

      <div class="row">
        <input type="email" class="input-field" placeholder="Email" name ="email" required />
        <input type="tel" class="input-field" placeholder="Phone" name = "phone" required />
      </div>

      <div class="row">
        <input type="text" class="input-field" placeholder="University/School" name = "uni" required />
        <input type="text" class="input-field" placeholder="Degree / Field of Expertise" name ="deg" required />
      </div>

      <div class="row">
        <input type="text" class="input-field" placeholder="Position" name ="post" required />
        <input type="number" class="input-field" placeholder="Years of Experience" name="exp" required />
      </div>
      
      <input type="password" class="input-field" placeholder="Enter Password" name = "pwd" required />
      <input type="password" class="input-field" placeholder="Confirm Password" name ="cpwd" required />

      <button class="signup-btn">Sign Up</button>
    </form>

    <div class="divider"></div>

    <div class="bottom-text">
      Already have an account?<br>
      <a href="teacherlogin.jsp">Sign In</a>
    </div>
  </div>
  
  <script>
	  const phoneInput = document.querySelector('input[name="phone"]');
	  const passwordInput = document.querySelector('input[name="pwd"]');
	  const confirmPasswordInput = document.querySelector('input[name="cpwd"]');
	  const form = document.querySelector('form');
	
	  const passwordStatus = document.createElement("div");
	  passwordStatus.style.fontSize = "14px";
	  passwordStatus.style.marginTop = "-15px";
	  passwordStatus.style.marginBottom = "10px";
	  passwordStatus.style.color = "#2c3848";
	  passwordInput.insertAdjacentElement("afterend", passwordStatus);
	
	  passwordInput.addEventListener("input", () => {
	    const pwd = passwordInput.value;
	    const hasLetters = /[a-zA-Z]/.test(pwd);
	    const isLongEnough = pwd.length >= 8;
	
	    if (!isLongEnough) {
	      passwordStatus.textContent = "Password is too short";
	      passwordStatus.style.color = "red";
	    } else if (!hasLetters) {
	      passwordStatus.textContent = "Must include letters";
	      passwordStatus.style.color = "orange";
	    } else {
	      passwordStatus.textContent = "Strong Password";
	      passwordStatus.style.color = "green";
	    }
	  });
	
	  form.addEventListener("submit", (e) => {
	    const phone = phoneInput.value.trim();
	    const pwd = passwordInput.value;
	    const cpwd = confirmPasswordInput.value;
	
	    // Phone validation
	    if (!/^0\d{9}$/.test(phone)) {
	      alert("Phone number must start with 0 and be exactly 10 digits.");
	      e.preventDefault();
	      return;
	    }
	
	    // Password validation
	    if (pwd.length < 8 || !/[a-zA-Z]/.test(pwd)) {
	      alert("Password must be at least 8 characters and include letters.");
	      e.preventDefault();
	      return;
	    }
	
	    // Confirm password match
	    if (pwd !== cpwd) {
	      alert("Passwords do not match.");
	      e.preventDefault();
	    }
	  });
	</script>
  

</body>
</html>
