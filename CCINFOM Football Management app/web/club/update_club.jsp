<%-- 
    Document   : update_club
    Created on : 11 20, 23, 6:22:56 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Club</title>
    </head>
    <body>
        <form action="update_club_processing.jsp">
            
            <jsp:useBean id="newClub" class="footballManagement.Clubs" scope="session"/>
            <jsp:useBean id="countryList" class="footballManagement.Countries" scope="session"/>
            <%
            // Receive values
            int vClubId = Integer.parseInt(request.getParameter("clubId"));
            newClub.setClubId(vClubId);
            newClub.getClub();
        %>
            Club Id         : <input type="text" id="clubId"         name="clubId" value="<%=request.getParameter("clubId")%>"readonly/> <br>
        
            Old Club Name   : <input type="text" id="oldClubName"    name="oldClubName" value="<%=newClub.getClubName()%>" maxlength="100" readonly/> <br>
            Old Host Country: <input type="text" id="oldHostCountry" name="oldHostCountry" value="<%=newClub.getHostCountryName()%>" maxlength="56" readonly/> <br>
            Old Club Status : <input type="text" id="oldClubStatus"    name="oldClubStatus" value="<%=newClub.getIsActive()%>" maxlength="100" readonly/> <br>

            New Club Name   : <input type="text" id="newClubName" name="newClubName" value="<%=newClub.getClubName()%>" maxlength="100"/> <br>
            New Country Name: <select id="newHostCountry" name="newHostCountry" value="">
                <option value="<%=countryList.getCountryCodeList().get(countryList.getCountryNameList().indexOf(newClub.getHostCountryName()))%>"><%=newClub.getHostCountryName()%></option>
                <%
                    countryList.getCountries();
                    for (int i = 0; i < countryList.getCountryCodeList().size(); i++) {
                %>
                <option value="<%=countryList.getCountryCodeList().get(i)%>"><%=countryList.getCountryNameList().get(i)%></option>
                <%}
                %>
            </select><br>

            New Club Status: <input type="checkbox" id="newIsActive" name="newIsActive" value="">
            <input type="submit" value="Submit" name="submitButton" />
        </form>
          
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
