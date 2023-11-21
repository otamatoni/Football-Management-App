<%-- 
    Document   : view_clubs
    Created on : 11 20, 23, 1:03:12 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Clubs</title>
    </head>
    <body>
        <form action="view_clubs.jsp">
            <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
            Name of Country to Filter For: <select id="countryCode" name="countryCode" value="">
                <option value=""></option>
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
        <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
        <%  String temp = null;
            if (!(request.getParameter("countryCode") == null || request.getParameter("countryCode").equals(""))) {
                temp = request.getParameter("countryCode");
            }
            
            if (temp == null) {%>
        
        <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Club Id</th>
                <th>Club Name</th>
                <th>Host Country</th>
            </tr>
            <%
                clubList.getClubsDisplay();
                for (int i = 0; i < clubList.getClubIdList().size(); i++) {
            %>
            <tr>
                <td><%=clubList.getClubIdList().get(i)%></td>
                <td><%=clubList.getClubNameList().get(i)%></td>
                <td><%=clubList.getHostCountryNameList().get(i)%></td>
            </tr>
            <%}%>
            
        </table>
        <%} else {%>
        <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Club Id</th>
                <th>Club Name</th>
                <th>Host Country</th>
            </tr>
            <%
                clubList.getClubsWhereCountryCode(request.getParameter("countryCode"));
                for (int i = 0; i < clubList.getClubIdList().size(); i++) {
            %>
            <tr>
                <td><%=clubList.getClubIdList().get(i)%></td>
                <td><%=clubList.getClubNameList().get(i)%></td>
                <td><%=clubList.getHostCountryNameList().get(i)%></td>
            </tr>
            <%}%>
            </table>
        <%}%>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
