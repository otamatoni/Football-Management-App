<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, footballApp.*, java.text.SimpleDateFormat, java.time.LocalDate, java.io.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Adding to Club</title>
</head>
<body>
    <%
    String errorMessage = null;

    try {
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

        int contractId = 0;
        String player_id = request.getParameter("player_to_register");
        String club_id = request.getParameter("club_to_register_to");
        String contractEnd_str = request.getParameter("contract_end_date");
        String contractValue = request.getParameter("contract_value");

        java.sql.Date date = new java.sql.Date(System.currentTimeMillis());
        String contractStart_str = date.toString();

        
        LocalDate a = LocalDate.parse(contractStart_str);
        LocalDate b = LocalDate.parse(contractEnd_str);
        
        java.sql.Date contractStart = java.sql.Date.valueOf(a);
        java.sql.Date contractEnd = java.sql.Date.valueOf(b);

        Double sal = Double.parseDouble(contractValue);
        
        Helpers h = new Helpers();
        if(h.isValidDate(contractEnd_str)){
            throw new Exception("End cannot be before Start");
        }
        
        Contracts c = new Contracts();
        c.setClubId(Integer.parseInt(club_id));
        c.setPlayerId(Integer.parseInt(player_id));
        c.setDateStart(contractStart);
        c.setDateEnd(contractEnd);
        c.setSalary(sal);
        String val = c.createContract();
        
        PreparedStatement stmt = conn.prepareStatement("SELECT MAX(contractId) as contract_id FROM contracts");
        ResultSet rst = stmt.executeQuery();

        while (rst.next()) {
            contractId = rst.getInt("contract_id");
        }

        
        Career car = new Career();
        car.setPlayerId(Integer.parseInt(player_id));
        car.setClubId(Integer.parseInt(club_id));
        car.setLatestContractId(contractId);
        car.setAppearances(0);
        car.setGoals(0);
        car.setAssists(0);
        car.createCareer();
        

        if (val.equals("Create Contract Success!")) {
    %>
            <h1>Contract Created Successfully!</h1>
    <%
        } else {
            errorMessage = "Failed to create contract";
        }

        conn.close();
    } catch (NumberFormatException e) {
        errorMessage = "Invalid number format";
        e.printStackTrace();
    } catch (SQLException e) {
        errorMessage = "An error occurred while processing the request";
        e.printStackTrace();
    } catch (Exception e) {
        errorMessage = e.getMessage();
    }

    if (errorMessage != null) {
    %>
        <h1>Error: <%= errorMessage %></h1>
    <%
    }
    
    
    


    %>
    <a href = "index.html"><button type="button">Back</button></a>
</body>
</html>
