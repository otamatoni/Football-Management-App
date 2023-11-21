<%-- 
    Document   : delete_country_processing
    Created on : 11 20, 23, 6:10:34 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Club Processing</title>
    </head>
    <body>
        
        
        <jsp:useBean id="clubToDelete" class="footballManagement.Clubs" scope="session"/>
        
        
        <%
            // Receive values
            int vClubId = Integer.parseInt(request.getParameter("clubId"));
            clubToDelete.setClubId(vClubId);
            String status = clubToDelete.deleteClub();
            
            if (status != "Delete Club Success!") {
                status = "Delete Club Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
