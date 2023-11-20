<%-- 
    Document   : update_club_select
    Created on : 11 20, 23, 6:21:46 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Select Club to Update</title>
    </head>
    <body>
        <form action="update_club.jsp">
            
            
            <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
            
            
            
            Name of Club to Update: <select id="clubId" name="clubId" value="">
                
                
                <%
                    clubList.getClubsDisplay();
                    for (int i = 0; i < clubList.getClubIdList().size(); i++) {
                %>
                <option value="<%=clubList.getClubIdList().get(i)%>"><%=clubList.getClubNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            <input type="submit" value="Select" name="selectButton" />
        </form>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
