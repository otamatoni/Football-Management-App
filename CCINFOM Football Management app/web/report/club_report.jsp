<%-- 
    Document   : club_report
    Created on : 11 21, 23, 3:15:48 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, java.text.*, java.util.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Club Report</title>
    </head>
    <body>
        <form action="club_report.jsp">
            
            
            <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
            
            
            
            Name of Club to Generate Report: <select id="clubId" name="clubId" value="">
                
                
                <%
                    clubList.getClubsDisplay();
                    for (int i = 0; i < clubList.getClubIdList().size(); i++) {
                %>
                <option value="<%=clubList.getClubIdList().get(i)%>"><%=clubList.getClubNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            
            Type of Report <select id="reportType" name ="reportType" value="">
                <option value="overall">Overall</option>
                <option value="monthly">Monthly</option>
                <option value="yearly">Yearly</option>
            </select>
            <input type="submit" value="Select" name="selectButton" />
            
        </form>
            
            <jsp:useBean id="contractList" class="footballManagement.Contracts" scope="session"/>
            
            <%
            String reportType = request.getParameter("reportType");
            
            if (reportType == null) {}
            else if (reportType.equals("overall")) {
            %>
            
            <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Overall Sum of Salaries Brokered</th>
            </tr>
            <%
                contractList.getOverallContractReportWhereClubId(Integer.parseInt(request.getParameter("clubId")));
                for (int i = 0; i < contractList.getSumSalaryList().size(); i++) {
            %>
            <tr>
                <td><%=String.format("%,.2f", contractList.getSumSalaryList().get(i))%></td>
            </tr>
            <%}%>
            </table>
            
            
            <%} else if (reportType.equals("monthly")) {%>
            
            <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Active Month and Year Period</th>
                <th>Sum of Salaries Payable</th>
            </tr>
            <%
                contractList.getMonthlyContractReportWhereClubId(Integer.parseInt(request.getParameter("clubId")));
                for (int i = 0; i < contractList.getMonthAndYearList().size(); i++) {
            %>
            <tr>
                <td><%=contractList.getMonthAndYearList().get(i)%></td>
                <td><%=String.format("%,.2f", contractList.getSumSalaryList().get(i))%></td>
            </tr>
            <%}%>
            </table>
            
            <%} else if (reportType.equals("yearly")) {%>
            
            <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Active Year Period</th>
                <th>Sum of Salaries Payable</th>
            </tr>
            <%
                contractList.getYearlyContractReportWhereClubId(Integer.parseInt(request.getParameter("clubId")));
                for (int i = 0; i < contractList.getYearList().size(); i++) {
            %>
            <tr>
                <td><%=contractList.getYearList().get(i)%></td>
                <td><%=String.format("%,.2f", contractList.getSumSalaryList().get(i))%></td>
            </tr>
            <%}%>
            </table>
            <%}%>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
            
        
    </body>
</html>
