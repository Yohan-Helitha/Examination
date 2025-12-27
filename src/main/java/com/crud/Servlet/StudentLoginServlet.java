package com.crud.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.crud.Model.Student;
import com.crud.Service.StudentService;


@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
    public StudentLoginServlet() {
        super();
      
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String email = request.getParameter("email");
		String pwd = request.getParameter("pwd");
		
		Student student = StudentService.validateStudent(email, pwd);
		
		if (student != null) {
            // Set session
            HttpSession session = request.getSession();
            session.setAttribute("student", student);
            session.setMaxInactiveInterval(60 * 60); // 30 minutes

            response.sendRedirect("home.jsp"); 
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("studentlogin.jsp").forward(request, response);
        }
		
	}

}
