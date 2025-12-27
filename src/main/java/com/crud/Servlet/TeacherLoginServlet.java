package com.crud.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.crud.Model.Teacher;
import com.crud.Service.TeacherService;


@WebServlet("/TeacherLoginServlet")
public class TeacherLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public TeacherLoginServlet() {
        super();
   
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String email = request.getParameter("email");
		String pwd = request.getParameter("pwd");
		
		Teacher teacher = TeacherService.validateTeacher(email, pwd);
		
		if (teacher != null) {
            // Set session
            HttpSession session = request.getSession();
            session.setAttribute("teacher", teacher);
            session.setMaxInactiveInterval(60 * 60); // 60 minutes

            response.sendRedirect("home.jsp"); 
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("teacherlogin.jsp").forward(request, response);
        }
		
	}

}
