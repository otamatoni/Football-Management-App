<%-- 
    Document   : update_club_processing
    Created on : 11 20, 23, 6:23:13 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Club Processing</title>
    </head>
    <body>
        <jsp:useBean id="clubTentative" class="footballApp.Clubs" scope="session"/>
        <%
            // Receive values
            int clubId = Integer.parseInt(request.getParameter("clubId"));
            String vNewClubName = request.getParameter("newClubName");
            String vNewHostCountry = request.getParameter("newHostCountry");
            boolean vNewIsActive = Boolean.parseBoolean(request.getParameter("newIsActive"));
            clubTentative.setClubId(clubId);
            clubTentative.setClubName(vNewClubName);
            clubTentative.setHostCountry(vNewHostCountry);
            clubTentative.setIsActive(vNewIsActive);
            
            String status = clubTentative.updateClub();
            
            if (status != "Update Club Success!") {
                status = "Update Club Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>

        <a href="index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
