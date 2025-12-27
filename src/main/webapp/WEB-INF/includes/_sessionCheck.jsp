<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.crud.Model.Student" %>
<%@ page import="com.crud.Model.Teacher" %>
<%
    Student student = (Student) session.getAttribute("student");
    Teacher teacher = (Teacher) session.getAttribute("teacher");
    
    if (student == null && teacher == null) {
        response.sendRedirect("role.jsp");
        return;
    }
%>
