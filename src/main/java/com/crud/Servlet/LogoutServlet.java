package com.crud.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public LogoutServlet() {
        super();
        
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		String message = "";

		if (session != null) {
		    if (session.getAttribute("student") != null) {
		        message = "Student logged out successfully";
		    } else if (session.getAttribute("teacher") != null) {
		        message = "Teacher logged out successfully";
		    }
		    session.invalidate(); // Invalidate session
		} else {
		    message = "You were already logged out.";
		}

		// Always redirect to home.jsp
		response.sendRedirect("home.jsp?message=" + java.net.URLEncoder.encode(message, "UTF-8"));
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
	}

}
