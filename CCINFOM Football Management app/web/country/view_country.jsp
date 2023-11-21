<%-- 
    Document   : view_country.jsp
    Created on : 11 20, 23, 12:55:46 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Countries</title>
    </head>
    <body>
        <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
        <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Country Code</th>
                <th>Country Name</th>
            </tr>
            <%
                countryList.getCountries();
                for (int i = 0; i < countryList.getCountryCodeList().size(); i++) {
            %>
            <tr>
                <td><%=countryList.getCountryCodeList().get(i)%></td>
                <td><%=countryList.getCountryNameList().get(i)%></td>
            </tr>
            <%}%>
            
        </table>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
