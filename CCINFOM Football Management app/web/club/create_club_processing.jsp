<%-- 
    Document   : create_club_processing
    Created on : 11 19, 23, 3:13:24 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Club Processing</title>
    </head>
    <body>
        <jsp:useBean id="clubTentative" class="footballManagement.Clubs" scope="session"/>
        <%@page import="java.util.*, footballManagement.*"%>
        <%
            // Receive values
            String vClubName = request.getParameter("clubName");
            String vHostCountry = request.getParameter("hostCountry");
            clubTentative.setClubName(vClubName);
            clubTentative.setHostCountry(vHostCountry);
            String status = clubTentative.createClub();
            
            if (status != "Create Club Success!") {
                status = "Create Club Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>
        
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
