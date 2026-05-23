<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>    
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>
    
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Request-Quizello</title>
        <link rel="stylesheet" href="CSS/list.css">
        <link rel="icon" href="Images/favicon.ico" type="image/x-icon">
    </head>
    <body>
        <div class="result">
            
            <%@ include file="WEB-INF/includes/_side.jsp" %>

            <div class="content">
            
            <c:if test="${not empty message}">
    			<div class="alert">${message}</div>
			</c:if>
            
                <div class="create">
                    <a href="re-correction.jsp" class="button">+ Create Request</a>
                </div>
            </div>
            
            <table class="request-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Teacher Email</th>
                        <th>Quiz Name</th>
                        <th>Module code</th>
                        <th>Date of Attempt</th>
                        <th>Reason</th>
                    </tr>
                </thead>
                <c:forEach var="req" items="${reqList}">
					<tr>
					    <td>${req.name}</td>
					    <td>${req.email}</td>
					    <td>${req.temail}</td>
					    <td>${req.quizname}</td>
					    <td>${req.module}</td>
					    <td>${req.date}</td>
					    <td>${req.reason}</td>
					    <td class="action-but">
                            <a href="EditConcern.jsp?id=${req.id}" class="edit-but"><img src="Images/pencil.gif" alt="edit"/></a>
                            <a href="Request?action=delete&id=${req.id}" onclick="return confirm('Are you sure you want to delete this exam?')" class="delete-but"><img src="Images/bin.gif" alt="delete" /></a>
                        </td>
					</tr>
				</c:forEach>
            </table>
        </div>   
    </body>
    
</html>