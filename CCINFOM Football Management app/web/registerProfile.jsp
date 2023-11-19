<%--
    Document   : registerProfile
    Created on : 11 16, 23, 10:44:16 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*, java.util.*,java.text.ParseException,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
    <head>
        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Profile to a Club</title>
    </head>
    <body>
        
        <jsp:useBean id = "A" class = "footballApp.Profiles" scope = "session"/>
        <%  //Receive Value from register.html
            int valid = 1;
            int status = 0;
            String v_first_name = request.getParameter("prof_FN_reg");
            String v_last_name = request.getParameter("prof_LN_reg");
            String v_birth_day = request.getParameter("prof_BD_reg");
            String v_country = request.getParameter("prof_nat_reg");
            String countryCode = "";
            
  
            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678")) {

            String q = "SELECT countryCode FROM countries WHERE countryName = ?";
            
            // Create a PreparedStatement
            PreparedStatement pstmt = conn.prepareStatement(q);
            pstmt.setString(1, v_country); // Set the country name as a parameter
            
            // Execute the query
            ResultSet rs = pstmt.executeQuery();

            // Process the result
            if (rs.next()) {
                countryCode = rs.getString("countryCode");
                System.out.println("Country Code: " + countryCode);
            } else {
                System.out.println("Country not found");
                valid = 0;
            }

            // Close the ResultSet, PreparedStatement, and Connection
            rs.close();
            pstmt.close();
            conn.close();
        } catch (SQLException e) {
            // Handle any SQL errors
            e.printStackTrace();
        }
        java.sql.Date sqlDate = null;
        if (v_birth_day != null && !v_birth_day.isEmpty()) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                
                java.util.Date utilDate = sdf.parse(v_birth_day);
                sqlDate = new java.sql.Date(utilDate.getTime());
            } catch (java.text.ParseException e) {
                
                e.printStackTrace();
                valid = 0;
                
            }
        }   
        Helpers h = new Helpers();
        if (!h.isValidDate(v_birth_day) || !h.isValidName(v_first_name) || !h.isValidName(v_last_name)){
            valid = 0;
        }
       
        if (valid != 0){
            A.setFirstName(v_first_name);
            A.setLastName(v_last_name);
            A.setBirthDate(sqlDate);
            A.setNationality(countryCode);
            status = A.register_profile();     
        }
         
        if (status == 1){%>
        <h1>Registering Successful</h1><br>
        <a href = "index.html"><button type="button">Back</button></a>
        <% }else{ %> 
        <h1>Registering Failed</h1><br>
        <a href = "index.html"><button type="button">Back</button></a>
        <% }%> 
    </body>
</html>
