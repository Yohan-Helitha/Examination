package com.crud.Servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.crud.Model.Exam;
import com.crud.Model.Teacher;
import com.crud.Service.ExamInsert;


@WebServlet("/ExamServlet")
public class ExamServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
    public ExamServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    
        //handle delete
        String action = request.getParameter("action");
        
        
        if ("delete".equals(action)) {
        	
        	String idStr = request.getParameter("id");
            int id = Integer.parseInt(idStr);
        	
            boolean success = ExamInsert.deleteExam(id);
            
            if (success) {
                response.sendRedirect("ExamServlet?message=Exam deleted");
            } else {
                response.sendRedirect("ExamServlet?message=Deletion failed");
            }
            return;
        }
        
        if("start".equals(action)) {
        	
        	String idS = request.getParameter("id");
        	int id = Integer.parseInt(idS);
        	
        	boolean success = ExamInsert.updateStatus(id, "Start");
        	
        	if(success) {
        		response.sendRedirect("ExamServlet#startedSection?message=Exam Started Successfully!");
        	}
        	else {
        		response.sendRedirect("ExamServlet#startedSection?message=Exam didn't started");
        	}
        	
        	return;
        }
        	
        if("end".equals(action)) {
        	
        	String idE = request.getParameter("id");
        	int Eid = Integer.parseInt(idE);
        	
        	boolean Esuccess = ExamInsert.updateStatus(Eid, "Ended");
        	
        	if(Esuccess) {
        		response.sendRedirect("ExamServlet#endedSection?message=Exam Ended!");
        	}
        	else {
        		response.sendRedirect("ExamServlet#endedSection?message=Exam did not ended");
        	}
        	
        	return;
        }	
        
        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");
        int tid = teacher.getId();
        
        List<Exam> exams = ExamInsert.getAllExam(tid);
        session.setAttribute("examList", exams);

        String message = request.getParameter("message");
        request.setAttribute("message", message);

        request.getRequestDispatcher("teacher.jsp").forward(request, response);      	
	
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int teacherId = 0;
		String teacherIdStr = request.getParameter("tId");

		if (teacherIdStr != null && !teacherIdStr.isEmpty()) {
		    try {
		        teacherId = Integer.parseInt(teacherIdStr);
		    } catch (NumberFormatException e) {
		        e.printStackTrace();
		    }
		}

		
		String id = request.getParameter("id");
		String code = request.getParameter("code");
		String name = request.getParameter("name");
		String stime = request.getParameter("stime");
		String etime = request.getParameter("etime");
		String pwd = request.getParameter("pass");
		String ins = request.getParameter("ins");
		String qbankId = request.getParameter("qbank");
		String navigation = request.getParameter("navigation");
		
			
		Exam em = new Exam(code, name, stime, etime, pwd, ins);
		em.setTid(teacherId);
		em.setQubankId(qbankId);
		em.setNavigation(navigation);
		
		boolean success;
		
		if(id != null && !id.isEmpty()) {
			
			em.setId(Integer.parseInt(id));
			
			success = ExamInsert.updateExam(em);
			
			if (success) {
				response.sendRedirect("ExamServlet#pendingSection?message=Exam updated successfully!");
	        } else {
	            response.sendRedirect("editExam.jsp?id=" + id + "&message=Exam update failed!");
	        }
			
		}
		else {
			
			success = ExamInsert.createExam(em);
		
			if (success) {
	            
				String message = request.getParameter("message");
				request.setAttribute("message", message);

				response.sendRedirect("ExamServlet#pendingSection?message=Exam created successfully!");
	        } else {
	        	
	        	String message = request.getParameter("message");
				request.setAttribute("message", message);

	            response.sendRedirect("createExam.jsp?message=Exam created unsuccessfully!");
	        }

			
		}
		
	}

}
