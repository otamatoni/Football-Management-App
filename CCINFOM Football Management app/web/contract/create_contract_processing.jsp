<%-- 
    Document   : create_contract_processing
    Created on : 11 21, 23, 10:02:42 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, java.text.*, java.util.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Contract Processing</title>
    </head>
    <body>
        <jsp:useBean id="contractTentative" class="footballManagement.Contracts" scope="session"/>
        <%
            // Receive values
            SimpleDateFormat dateFormat = new SimpleDateFormat("YYYY-MM-dd");
            int playerId = Integer.parseInt(request.getParameter("playerId"));
            int clubId = Integer.parseInt(request.getParameter("clubId"));
            java.sql.Date dateStart = new java.sql.Date(dateFormat.parse(request.getParameter("dateStart")).getTime());
            java.sql.Date dateEnd = new java.sql.Date(dateFormat.parse(request.getParameter("dateEnd")).getTime());
            double salary = Double.parseDouble(request.getParameter("salary"));
            
            contractTentative.setPlayerId(playerId);
            contractTentative.setClubId(clubId);
            contractTentative.setDateStart(dateStart);
            contractTentative.setDateEnd(dateEnd);
            contractTentative.setSalary(salary);
            
            String status = contractTentative.createContractWithChecking();
            
            if (status != "Create Contract Success!") {
                status = "Create Contract Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>
        
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
