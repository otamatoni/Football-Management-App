<%-- 
    Document   : delete_country_select
    Created on : 11 19, 23, 9:17:20 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete a Country</title>
    </head>
    <body>
        <form action="delete_country_processing.jsp">
            <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
            Name of Country to Delete: <select id="countryCode" name="countryCode" value="">
                <%
                    countryList.getCountries();
                    for (int i = 0; i < countryList.getCountryCodeList().size(); i++) {
                %>
                <option value="<%=countryList.getCountryCodeList().get(i)%>"><%=countryList.getCountryNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            <input type="submit" value="Select" name="selectButton" />
        </form>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
