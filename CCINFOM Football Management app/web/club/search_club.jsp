<%-- 
    Document   : search_club_select
    Created on : 11 21, 23, 4:13:46 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="footballManagement.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Select a Club to Display</title>
    </head>
    <body>
        <form action="search_club.jsp">
            
            
            <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
            <jsp:useBean id="c" class="footballManagement.Clubs" scope="session"/>
            
            
            
            Name of Club to Display: <select id="clubId" name="clubId" value="">
                
                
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
            
        <%
            if (request.getParameter("clubId") == null) {}
            
            else {
                c.setClubId(Integer.parseInt(request.getParameter("clubId")));
                c.getClub();
            
        %>
        <h1>Club Id</h1>
        <%=c.getClubId()%>
        <h1>Club Name</h1>
        <%=c.getClubName()%>
        
        <h1>Host Country</h1>
        <%=c.getHostCountryName()%> <br>

        <h1>Status</h1>
        <%=c.getIsActive()%> <br>
        
        <%}%>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
