<%-- 
    Document   : update_country_processing
    Created on : 11 19, 23, 8:56:14 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Country Processing</title>
    </head>
    <body>
        <jsp:useBean id="countryTentative" class="footballManagement.Countries" scope="session"/>
        <%
            // Receive values
            String vOldCountryCode = request.getParameter("countryCode");
            String vNewCountryName = request.getParameter("newCountryName");
            countryTentative.setCountryCode(vOldCountryCode);
            countryTentative.setCountryName(vNewCountryName);
            
            String status = countryTentative.updateCountry();
            
            if (status != "Update Country Success!") {
                status = "Update Country Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>

        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
