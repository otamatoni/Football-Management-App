<%-- 
    Document   : create_club
    Created on : 11 19, 23, 3:04:51 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Club</title>
    </head>
    <body>
        <form action="create_club_processing.jsp">
            Club Name   : <input type="text" id="clubName" name="clubName" value="" maxlength="100"/> <br>
            <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
            Host Country: <select id="hostCountry" name="hostCountry" value="">
                <option value=""></option>
                <%
                    countryList.getCountries();
                    for (int i = 0; i < countryList.getCountryCodeList().size(); i++) {
                %>
                <option value="<%=countryList.getCountryCodeList().get(i)%>"><%=countryList.getCountryNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            <input type="submit" value="Submit" name="submitButton" />
        </form>
            <a href="index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
