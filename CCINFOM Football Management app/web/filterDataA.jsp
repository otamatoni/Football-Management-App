<%@page import="java.sql.*,java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Filtered Profiles</title>
</head>
<body>

    <%
        String selectedFilter = request.getParameter("filter");
        String filterYear = request.getParameter("filterYear");
        String filterNationality = request.getParameter("filterNationality");

        if (selectedFilter != null && !selectedFilter.isEmpty()) {
            try {
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                StringBuilder q = new StringBuilder("SELECT * FROM profiles WHERE 1=1");

                if (selectedFilter.equals("a") && filterYear != null && !filterYear.isEmpty()) {
                    q.append(" AND YEAR(birthdate) LIKE ?;");
                } else if (selectedFilter.equals("b") && filterNationality != null && !filterNationality.isEmpty()) {
                    q.append(" AND nationality = ?");
                }

                PreparedStatement st = conn.prepareStatement(q.toString());

                // Set the value for the placeholder based on the selected filter type
                if (selectedFilter.equals("a")) {
                    st.setString(1, filterYear);
                } else if (selectedFilter.equals("b")) {
                    st.setString(1, filterNationality);
                }

                ResultSet rs = st.executeQuery();
    %>

    <table border="1">
        <tr>
            <th>Profile ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Birth Date</th>
            <th>Nationality</th>
        </tr>

        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt("profileId") %></td>
            <td><%= rs.getString("firstName") %></td>
            <td><%= rs.getString("lastName") %></td>
            <td><%= rs.getDate("birthDate") %></td>
            <td><%= rs.getString("nationality") %></td>
        </tr>
        <% } %>
    </table>

    <% 
                // Close resources
                rs.close();
                st.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    %>

</body>
</html>
