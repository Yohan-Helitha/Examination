package com.crud.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.Teacher;
import com.crud.Service.TeacherService;

@WebServlet("/TeacherSignupServlet")
public class TeacherSignupServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public TeacherSignupServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String fname = request.getParameter("fname");
		String lname = request.getParameter("lname");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String uni = request.getParameter("uni");
		String deg = request.getParameter("deg");
		String post = request.getParameter("post");
		int exp = Integer.parseInt(request.getParameter("exp"));
		String pwd = request.getParameter("pwd");
		String cpwd = request.getParameter("cpwd");
		
		if(!pwd.equals(cpwd)) {
			request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("teacherSignup.jsp").forward(request, response);
            return;
		}
		
		Teacher t = new Teacher(fname, lname, email, phone, pwd, deg, uni, post, exp);
		
		boolean success = TeacherService.insertTeacher(t);
		
		if(success) {
			response.sendRedirect("teacherlogin.jsp");
		}else {
			request.setAttribute("error", "Signup failed. Try again.");
            request.getRequestDispatcher("teacherSignup.jsp").forward(request, response);
		}
		
	}

}
