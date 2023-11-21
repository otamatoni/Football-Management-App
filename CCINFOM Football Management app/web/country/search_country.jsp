<%-- 
    Document   : search_country
    Created on : 11 21, 23, 4:48:57 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Select Country to Display</title>
    </head>
    <body>
        <jsp:useBean id="country" class="footballManagement.Countries" scope="session"/>
        <form action="search_country.jsp">
            <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
            Name of Country to Display <select id="countryCode" name="countryCode" value="">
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
            
        <% if (request.getParameter("countryCode") == null) {}
        else {
            country.setCountryCode(request.getParameter("countryCode"));
            country.getCountry();
        %>
        <h1>Country Code</h1>
        <%=country.getCountryCode()%>
        <h1>Country Name</h1>
        <%=country.getCountryName()%> <br>
        
        <%}%>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
