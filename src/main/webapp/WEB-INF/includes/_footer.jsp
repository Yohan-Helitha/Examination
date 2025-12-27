<%@ page import="java.util.*, java.text.*" %>
    <%
    Date currentDate = new Date();
    SimpleDateFormat topFormat = new SimpleDateFormat("dd.MM");
    SimpleDateFormat bottomFormat = new SimpleDateFormat("yyyy EEEE");

    String dateTop = topFormat.format(currentDate);
    String dateBottom = bottomFormat.format(currentDate);
%>

<footer class="footer">
	  <div class="footer-content">
	    <div class="date-container">
	      <div class="date-top" id="dateTop"><%= dateTop %></div>
	      <div class="date-bottom" id="dateBottom"><%= dateBottom %></div>
	    </div>
	    <div class="bar"></div>
	    <div class="footer-links">
	      <ul>
	        <li><span><a href="home.jsp">Home</a></span></li>
	        <li><span><a href="Feedback.jsp">Feedback</a></span></li>
	        <li><span><a href="faq.jsp">FAQ</a></span></li>
	        <li><span><a href="aboutUs.jsp">About US</a></span></li>
	      </ul>
	    </div>
	    <div class="footer-bottom">
	      © 2025 ExamEase. Empowering Education Digitally.
	    </div>
	  </div>
</footer>