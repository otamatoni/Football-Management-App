<%-- 
    Document   : readAplayer
    Created on : 11 18, 23, 4:33:02 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, footballApp.*, java.util.*,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Read a player</title>
</head>
<body>
    <% 
        int success = 0;
        int ctr = 0;
        String res = request.getParameter("prof_to_read");
        String profiles_ids = "";
        String profiles_firstName = "";
        String profiles_lastName = "";
        java.sql.Date profiles_birthdate = null;
        String profiles_nationality = "";
        String country_name = "";
        String birth_date = "";
        String profiles_active = "";
        try {
            // Establish connection
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            
            String q = "SELECT * FROM profiles WHERE profileId = ?";
            
            PreparedStatement st = conn.prepareStatement(q);
            st.setString(1, res);
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                profiles_ids = rs.getString("profileId");
                profiles_firstName = rs.getString("firstName");
                profiles_lastName = rs.getString("lastName");
                profiles_birthdate = rs.getDate("birthdate");
                profiles_nationality = rs.getString("nationality");
                
                if(rs.getInt("isDeleted") == 1){
                    profiles_active = "Deleted";
                } else {
                profiles_active = "Not Deleted";
                }
            }
            
            q = "SELECT countryName FROM countries WHERE countryCode = ?";
            PreparedStatement pst = conn.prepareStatement(q);
            pst.setString(1, profiles_nationality);
            ResultSet rs2 = pst.executeQuery();
            
            while (rs2.next()) {
                country_name = rs2.getString("countryName");
            }
            
            java.util.Date utilDate = new java.util.Date(profiles_birthdate.getTime());
            SimpleDateFormat dateFormat = new SimpleDateFormat("MMMM dd, yyyy");
            birth_date = dateFormat.format(utilDate);
            conn.close();
            st.close();
            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    %>
    <% if (!profiles_ids.isEmpty()) { %>
        <h1>ID: </h1><p><%= profiles_ids %></p>
        <h1>First Name: </h1><p><%= profiles_firstName %></p>
        <h1>Last Name: </h1><p><%= profiles_lastName %></p>
        <h1>Birth date: </h1><p><%= birth_date %></p>
        <h1>Nationality: </h1><p><%= country_name %></p>
        <h1>Is Deleted: </h1><p><%= profiles_active %></p>
    <% } else { %>
        <h1>No data found for the given profile ID.</h1>
    <% } %>
    <a href = "index.html"><button type="button">Back</button></a>
</body>
</html>
