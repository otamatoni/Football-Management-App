<%-- 
    Document   : filterData
    Created on : 11 21, 23, 2:44:12 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, footballApp.*,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Filtering Profiles</title>
    </head>
    <body>

        <%
            String selectedFilter = request.getParameter("filter");
            String filterValue = request.getParameter("filterValue");
            String filterNationality = request.getParameter("filterNationality");
        %>


        <form action="filterDataA.jsp" method="get">
            <%
                if (selectedFilter != null && !selectedFilter.isEmpty()) {
                    if (selectedFilter.equals("yearFilter")) {
            %>
            <label for="filterValue">Enter Year:</label>
            <input type="text" id="filterValue" name="filterYear" placeholder="Enter Year"><br>
            <input type="hidden" name="filter" value="a">
            <%
            } else if (selectedFilter.equals("Nationality")) {
            %>
            <input type="hidden" name="filter" value="b">
            <label for="filterNationality">Select Nationality:</label>
            <select id="filterNationality" name="filterNationality">
                <option value="" disabled selected>Nationalities</option>
                <%
                    try {
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                        Statement st = con.createStatement();
                        String q = "SELECT * From countries";
                        ResultSet rs = st.executeQuery(q);

                        while (rs.next()) {
                            String val = rs.getString("countryCode");
                            String country = rs.getString("countryName");
                %>
                <option value="<%= val%>"><%= country%></option>
                <%
                        }
                        rs.close();
                        st.close();
                        con.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select><br>
            
            <%
                    }
                }
            %>
            <input type="submit" value="Submit">
        </form>

        <a href="index.html"><button type="button">Back</button></a>

    </body>
</html>
