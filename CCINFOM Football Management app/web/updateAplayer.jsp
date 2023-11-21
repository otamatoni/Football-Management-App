<%-- 
    Document   : updateAplayer
    Created on : 11 18, 23, 7:56:25 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, footballApp.*, java.util.*,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>updating player</title>
    </head>
    <body>
        <% 
            int rowsAffected = 0;
            Helpers h = new Helpers();
            String profile_ids = request.getParameter("player_id");
            String profiles_firstName = request.getParameter("prof_FN_reg");
            String profiles_lastName = request.getParameter("prof_LN_reg");
            String birth_date = request.getParameter("prof_BD_reg");
            String country = request.getParameter("prof_nat_up");
            String isDeleted = request.getParameter("isDeleted");
             PreparedStatement pstmt = null;
   
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678")) {

            if (profile_ids == "" || !h.isValidName(profiles_firstName)|| !h.isValidName(profiles_lastName) || !h.isValidDate(birth_date)|| country == "") {
            out.println("<h1>Invalid Information (Information is either incomplete or invalid)!</h1>");
            } else {
            
                String sql = "UPDATE profiles SET firstName=?, lastName=?, birthdate=?, nationality=?, isDeleted=? WHERE profileId=?";
                pstmt = conn.prepareStatement(sql);

                pstmt.setString(1, profiles_firstName);
                pstmt.setString(2, profiles_lastName);
                pstmt.setString(3, birth_date);
                pstmt.setString(4, country);
                pstmt.setString(5,isDeleted);
                pstmt.setString(6, profile_ids);
                

                rowsAffected = pstmt.executeUpdate();
            }
                if (rowsAffected > 0) {
                    out.println("<h1>Player information updated successfully!</h1>");
                } else {
                    out.println("<h1>No records updated, Missing Information or Error!</h1>");                   
                }
                conn.close();
            } catch (SQLException e) {
            // Handle any SQL errors
            e.printStackTrace();
        }
        %>
        

    <a href = "index.html"><button type="button">Back</button></a>
    </body>
</html>
