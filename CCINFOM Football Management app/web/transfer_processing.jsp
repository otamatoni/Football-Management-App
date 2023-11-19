<%-- 
    Document   : transfer_processing
    Created on : 11 14, 23, 9:55:06 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Transfer Processing</title>
    </head>
    <body>
        <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
        <% 
            T.setPlayerId(Integer.parseInt(request.getParameter("pname")));
            T.setSellerId(Integer.parseInt(request.getParameter("sname")));
            T.setBuyerId(Integer.parseInt(request.getParameter("bname")));
            T.setAmount(Double.parseDouble(request.getParameter("amount")));
            T.setAcqDate(request.getParameter("acqdate"));
            T.setSalary(Float.parseFloat(request.getParameter("salary")));
            T.setStartDate(request.getParameter("startdate"));
            T.setEndDate(request.getParameter("enddate"));
            
            int status = T.updateTables();
            if (status == 2) {
        %>
        <h1> Selected seller does not have a contract with that player.</h1>
        <% } else if (status == 1) { %>
        <h1>Transfer Player Successful</h1>
        <% } else { %>
        <h1>Transfer Player Failed</h1>
        <% } %>
        
        <a href="index.html"><button type="button">Back</button></a>    </body>

    </body>
</html>
