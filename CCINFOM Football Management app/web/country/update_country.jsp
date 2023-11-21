<%-- 
    Document   : update_country
    Created on : 11 19, 23, 8:42:15 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Country</title>
    </head>
    <body>
        <form action="update_country_processing.jsp">
            <jsp:useBean id="newCountry" class="footballManagement.Countries" scope="session"/>
            <%
            // Receive values
            String vCountryCode = request.getParameter("countryCode");
            newCountry.setCountryCode(vCountryCode);
            newCountry.getCountry();
        %>
            Country Code: <input type="text" id="countryCode" name="countryCode" value="<%=newCountry.getCountryCode()%>" maxlength="3" readonly/> <br>
            Old Country Name: <input type="text" id="oldCountryName" name="oldCountryName" value="<%=newCountry.getCountryName()%>" maxlength="56" readonly/> <br>
            New Country Name: <input type="text" id="newCountryName" name="newCountryName" value="<%=newCountry.getCountryName()%>" maxlength="56"/> <br>
            <input type="submit" value="Submit" name="submitButton" />
        </form>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
