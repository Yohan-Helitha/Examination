<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ page import="java.sql.*, java.util.*, com.crud.Model.Annou_model, com.crud.util.*" %>
<%
    List<Annou_model> announcements = new ArrayList<>();

    try {
       	
    	Connection con = DBConnection.getConnection();
    	
        String sql = "SELECT * FROM annou WHERE target_audience = 'students' OR target_audience = 'both'";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Annou_model annou = new Annou_model(
                rs.getInt("id"),
                rs.getString("annou_title"),
                rs.getString("date"),
                rs.getString("target_audience"),
                rs.getString("details"),
                rs.getString("tid")
            );
            announcements.add(annou);
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    request.setAttribute("announcements", announcements);
%>
    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Announcement</title>
<link rel="stylesheet" href="CSS/studentAnnou.css">
<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>

	<div class="result">
		<%@ include file="WEB-INF/includes/_side.jsp" %>
	</div>
	
	<div class="anou">
	
		<div class="title">
			<h1>Announcement</h1>
			<img src="https://cdn-icons-png.flaticon.com/512/724/724715.png" alt="announcement-icon" width="40" height="40">
		</div>
		
		<div class="annou-card">
		    <c:forEach var="annou" items="${announcements}">
		        <div class="card">
		            <h4><c:out value="${annou.annou_title}" /></h4>
		            <p><c:out value="${annou.details}" /></p>
		            <small><c:out value="${annou.date}" /></small>
		        </div>
		    </c:forEach>
		</div>	    
	</div>

</body>
</html>