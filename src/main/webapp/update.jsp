<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*, com.crud.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Insert title here</title>
	<link rel="stylesheet" href="CSS/Update.css">
	<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
</head>
<body>
	<%
    	String id = request.getParameter("id");
		
		String annou_title = "";
		String date = "";
		String target_audience = ""; 
		String details = "";
	
		if(id != null){
			
			int convertedID = Integer.parseInt(id);
			
			Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT * FROM annou WHERE id = ?");
	        ps.setInt(1, Integer.parseInt(id));
	        ResultSet rs = ps.executeQuery();
	        
	        if(rs.next()){
	        	annou_title = rs.getString("annou_title");
	        	date = rs.getString("date");
	        	target_audience = rs.getString("target_audience");
	        	details = rs.getString("details");
	        }
	        
	        rs.close();
	        ps.close();
	        con.close();

		}
	%>
	
	<div class="form-container">
    <h1><br>Update Announcement<br><br></h1>
    <form action="UpdateServlet" method="post">
    
    	<label for="id">ID:</label><br>
        <input type="text" id="id" name="id" value ="<%=id%>" readonly><br><br>

        <label for="annou_title">Announcement Title:</label><br>
        <input type="text" id="title" name="annou_title" value ="<%=annou_title%>" ><br><br>

        <label for="date">Date:</label><br>
        <input type="text" id="date" name="date" value ="<%=date%>"><br><br>

        <label for="target_audience">Select Target Audience:</label>

        <select id="target_audience" name="target_audience">
    		<option value="students" <%= "students".equals(target_audience) ? "selected" : "" %>>Students</option>
    		<option value="staff" <%= "staff".equals(target_audience) ? "selected" : "" %>>Staff</option>
    		<option value="both" <%= "both".equals(target_audience) ? "selected" : "" %>>Both</option>
		</select>


        <label for="description">Details:</label><br>
        <textarea id="details" name="details" rows="5" cols="40"><%=details%></textarea><br><br>

        <input type="submit" value="Post Announcement">

        
    </form>
    </div>
	
</body>
</html>