<%-- 
    Document   : delete_country_processing
    Created on : 11 19, 23, 9:19:33 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Country Processing</title>
    </head>
    <body>
        <jsp:useBean id="countryToDelete" class="footballManagement.Countries" scope="session"/>
        <%
            // Receive values
            String vCountryCode = request.getParameter("countryCode");
            countryToDelete.setCountryCode(vCountryCode);
            String status = countryToDelete.deleteCountry();
            
            if (status != "Delete Country Success!") {
                status = "Delete Country Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
