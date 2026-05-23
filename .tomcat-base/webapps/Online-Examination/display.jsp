<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<link rel="stylesheet" href="CSS/display.css"> 
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
	<link rel="icon" href="Images/favicon.ico" type="image/x-icon">
<title>Posted Announcements</title>
</head>
<body>

	<div class="main-content">

	    <h2>Posted Announcements</h2>

    <table border="1" cellpadding="10" cellspacing="0">
           
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Date</th>
                    <th>Target Audience</th>
                    <th>Details</th>
                    <th>View</th>
                    <th>Update</th>
                    <th>Delete</th>
                </tr>
            
            	<c:forEach var = "annou" items = "${allAnnou}">
                	<tr>
                        <td>${annou.id}</td>
                        <td>${annou.annou_title}</td>
                        <td>${annou.date}</td>
                        <td>${annou.target_audience}</td>
                        <td>${annou.details}</td>
                        <td>
                            <input type="button" value="View" class="popup-button" onclick="showPopup(this)">
                        </td>
                        <td>
                        	<a href="update.jsp?id=${annou.id}">
                            	<input type="button" value="Update">
                            </a>
                        </td>
                        <td>
                        	<form action="DeleteServlet" method="post">
    							<input type="hidden" name="id" value="${annou.id}">
    							<input type="submit" value="Delete">
							</form>

                       	</td>
                    	
                	</tr>
                </c:forEach>

                <script>

                    //closes the close button when refreshing the page
                    window.onload = function() {
                        document.getElementById("popup").style.display = "none";
                    };                    

                    function showPopup(btn) {
                      // Get the parent row of the clicked button
                      var row = btn.parentNode.parentNode;
                  
                      // Get data from each cell in the row
                      	var id = row.cells[0].innerText;
  						var annou_title = row.cells[1].innerText;
  						var date = row.cells[2].innerText;
  						var target_audience = row.cells[3].innerText;
  						var details = row.cells[4].innerText;
                  
                      // Fill the popup content
  						document.getElementById("popup-content").innerHTML =
   						"<strong>ID:</strong> " + id + "<br>" +
    					"<strong>Title:</strong> " + annou_title + "<br>" +
    					"<strong>Date:</strong> " + date + "<br>" +
    					"<strong>Audience:</strong> " + target_audience + "<br>" +
    					"<strong>Details:</strong> " + details;
                  
                      // Show the popup
                      document.getElementById("popup").style.display = "block";
                    }
                  
                    function closePopup() {
                      document.getElementById("popup").style.display = "none";
                    }
                  </script>
 			
    </table>
    
    	
 		<div class="popup-box" id="popup">
            <p id="popup-content"></p>
                 <button class="popupCloseBtn" onclick="closePopup()">Close</button>
        </div>

           <a href = "Annou_create.jsp">
                 <button class = "addAnnoubtn" >Add Announcement</button>
           </a>
    </div>
           
    <%@ include file = "WEB-INF/includes/_bottom.jsp" %>
	<script src="script.js"></script>
</body>
</html>