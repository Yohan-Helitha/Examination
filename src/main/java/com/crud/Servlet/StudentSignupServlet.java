package com.crud.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.Student;
import com.crud.Service.StudentService;


@WebServlet("/StudentServlet")
public class StudentSignupServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
    public StudentSignupServlet() {
        super();

    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String fname = request.getParameter("fname");
		String lname = request.getParameter("lname");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String bday = request.getParameter("bday");
		String deg = request.getParameter("degree");
		String pwd = request.getParameter("pwd");
		String cpwd = request.getParameter("cpwd");
		
		if(!pwd.equals(cpwd)) {
			request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("studentSignup.jsp").forward(request, response);
            return;
		}
		
		Student st = new Student(fname, lname, email, phone, pwd, deg, bday);
		
		boolean success = StudentService.insertStudent(st);
		
		if(success) {
			response.sendRedirect("studentlogin.jsp");
		}else {
			request.setAttribute("error", "Signup failed. Try again.");
            request.getRequestDispatcher("studentSignup.jsp").forward(request, response);
		}
		
	}

}
