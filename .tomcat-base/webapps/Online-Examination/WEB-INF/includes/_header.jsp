<%@ include file="_sessionCheck.jsp" %>
<div class="nav"> 
      <div class="navigation">
        <nav>
          <ul>
            <li><span><a href="home.jsp">Home</a></span></li>
            <li><span><a href="Feedback.jsp">Feedback</a></span></li>
            <li><span><a href="faq.jsp">FAQ</a></span></li>
            <li><span><a href="aboutUs.jsp">About US</a></span></li>
          </ul>
        </nav>
      </div>

      	<div class="log">
		    <%
		        if (student != null) {
		    %>
		        <div class="welcome-note">
		        	<a href="StudenProfile.jsp#personal-info">
        				<span>Welcome, <%= student.getFname() %></span>
        			</a>
    			</div>
    			
    		<% 
		        }else if (teacher != null) { 
    		%>
    			<div class="welcome-note">
		        	<a href="TeacherProfile.jsp#personal-info">
        				<span>Welcome, <%= teacher.getFname() %></span>
        			</a>
    			</div>
		    <%
		        } else {
		    %>
		        <button class="login-btn"><a href="role.jsp">Login</a></button>
		        <button class="signup-btn"><a href="role.jsp">Sign Up</a></button>
		    <%
		        }
		    %>
		</div>
    </div>