<%-- 
    Document   : create_country_processing
    Created on : 11 18, 23, 2:26:27 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, footballManagement.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Country Processing</title>
    </head>
    <body>
        <jsp:useBean id="countryTentative" class="footballManagement.Countries" scope="session"/>
        <%
            // Receive values
            String vCountryCode = request.getParameter("countryCode");
            String vCountryName = request.getParameter("countryName");
            countryTentative.setCountryCode(vCountryCode);
            countryTentative.setCountryName(vCountryName);
            String status = countryTentative.createCountry();
            
            if (status != "Create Country Success!") {
                status = "Create Country Failed!\nError Message: " + status;
            }
        %>
        
        <%=status%> <br>

        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
