<%-- 
    Document   : delete_contract_processing
    Created on : 11 20, 23, 11:50:16 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Contract Processing</title>
    </head>
    <body>
        <jsp:useBean id="contractToDelete" class="footballManagement.Contracts" scope="session"/>
        
        
        <%
            // Receive values
            int vContractId = Integer.parseInt(request.getParameter("contractId"));
            contractToDelete.setContractId(vContractId);
            String status = contractToDelete.deleteContract();
            
            if (status != "Delete Contract Success!") {
                status = "Delete Contract Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
