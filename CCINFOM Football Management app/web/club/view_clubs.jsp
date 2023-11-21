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
        <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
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
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
