package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.crud.DAO.ResultService;
import com.crud.Model.Result;
import com.crud.Model.Student;
import com.crud.Service.ResultServiceImp;


@WebServlet("/StudentResultServlet")
public class StudentResultServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	private ResultService resultService;
	
	 @Override
	    public void init() {
	        resultService = new ResultServiceImp();
	    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		HttpSession session = request.getSession();
		Student student = (Student) session.getAttribute("student");
		
        if (student == null) {
            response.sendRedirect("role.jsp");
            return;
        }
        
        int sid = student.getId();

        List<Result> results = resultService.getResultsByStudentId(sid);
        request.setAttribute("examResults", results);
        request.setAttribute("showSection", "examination");
        RequestDispatcher dispatcher = request.getRequestDispatcher("StudenProfile.jsp");
        dispatcher.forward(request, response);

    }
		

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		
	}

}
