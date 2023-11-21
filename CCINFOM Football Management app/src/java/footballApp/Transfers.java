package footballApp;

import java.sql.*;
import java.util.ArrayList;

public class Transfers {
    
    private int acqId;
    private int playerId;
    private int sellerId;
    private int buyerId;
    private double amount;
    private String acqDate;
    private double salary;
    private String startDate;
    private String endDate;
    
    private ArrayList<Integer> acqIds = new ArrayList<>();
    private ArrayList<Integer> profileIds = new ArrayList<>();
    private ArrayList<String> playerNames = new ArrayList<>();
    private ArrayList<Integer> clubIds = new ArrayList<>();
    private ArrayList<String> clubNames = new ArrayList<>();
    private ArrayList<String> sellerNames = new ArrayList<>();
    private ArrayList<String> amountsFormatted = new ArrayList<>();
    private ArrayList<String> acqDates = new ArrayList<>();
    private ArrayList<Integer> sellerIds = new ArrayList<>();
    private ArrayList<Boolean> isDeleteds = new ArrayList<>();
    
    private void clearData(){
            acqIds.clear();
            profileIds.clear();
            playerNames.clear();
            clubIds.clear();
            clubNames.clear();
            sellerNames.clear();
            amountsFormatted.clear();
            acqDates.clear();
            sellerIds.clear();
            isDeleteds.clear();
    }
    
    public int getTransferData(int flag){
        try {
            clearData();
            
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt;
            if (flag == 1)
                pstmt = conn.prepareStatement("SELECT t.transferId, p.profileId, CONCAT(p.firstName, \" \", p.lastName) AS name, buyer.clubName AS buyerName, seller.clubName AS sellerName, FORMAT(t.amount, 2) AS amount, DATE_FORMAT(t.acquisitionDate, '%M %e, %Y') AS acquisitionDate, t.isDeleted AS tisDeleted FROM transfers t JOIN profiles p ON p.profileId=t.playerId JOIN clubs buyer ON t.buyerId=buyer.clubId JOIN clubs seller ON t.sellerId=seller.clubId;");
            else {
                pstmt = conn.prepareStatement("SELECT t.transferId, p.profileId, CONCAT(p.firstName, \" \", p.lastName) AS name, buyer.clubName AS buyerName, seller.clubName AS sellerName, FORMAT(t.amount, 2) AS amount, DATE_FORMAT(t.acquisitionDate, '%M %e, %Y') AS acquisitionDate, t.isDeleted AS tisDeleted FROM transfers t JOIN profiles p ON p.profileId=t.playerId JOIN clubs buyer ON t.buyerId=buyer.clubId JOIN clubs seller ON t.sellerId=seller.clubId WHERE t.playerId=?;");
                pstmt.setInt(1, playerId);
            }
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                acqIds.add(rs.getInt("transferId"));
                profileIds.add(rs.getInt("profileId"));
                playerNames.add(rs.getString("name"));
                clubNames.add(rs.getString("buyerName"));
                sellerNames.add(rs.getString("sellerName"));
                amountsFormatted.add(rs.getString("amount"));
                acqDates.add(rs.getString("acquisitionDate"));
                isDeleteds.add(rs.getBoolean("tisDeleted"));
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }      
    }
    
    public int getPlayerData () {
      try {
          clearData();
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt = conn.prepareStatement("SELECT profileId, CONCAT(firstName, \" \",lastName) AS name FROM profiles WHERE isDeleted != 1");
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                profileIds.add(rs.getInt("profileId"));
                playerNames.add(rs.getString("name"));
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }           
    }
    
    public int getAllPlayerData () {
      try {
          clearData();
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt = conn.prepareStatement("SELECT profileId, CONCAT(firstName, \" \",lastName) AS name FROM profiles");
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                profileIds.add(rs.getInt("profileId"));
                playerNames.add(rs.getString("name"));
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }           
    }
    
    public int getSellerData(){
        try {
            clearData();
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt = conn.prepareStatement("SELECT c.clubId, c.clubName FROM contracts cr JOIN clubs c ON c.clubId = cr.clubId WHERE playerId = ? AND c.isDeleted != 1 AND cr.isDeleted != 1 GROUP BY clubId, playerId");
            pstmt.setInt(1, playerId);
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                sellerIds.add(rs.getInt("clubId"));
                sellerNames.add(rs.getString("clubName"));              
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }   
    }
    
    public int getClubData(){
      try {
          clearData();
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt = conn.prepareStatement("SELECT clubId, clubName FROM clubs WHERE isDeleted != 1");
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                clubIds.add(rs.getInt("clubId"));
                clubNames.add(rs.getString("clubName"));              
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }     
    }
    
    public int getAllClubData(){
      try {
          clearData();
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            PreparedStatement pstmt = conn.prepareStatement("SELECT clubId, clubName FROM clubs");
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            
            // 7. Get the results
            while (rs.next()) {
                clubIds.add(rs.getInt("clubId"));
                clubNames.add(rs.getString("clubName"));              
            }
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            System.out.println(e.getMessage());  
            return 0;
        }     
    }
    
    public int updateTables(){
        try {
            clearData();
            // add to transfers
            // 1. Instantiate a connection variable
            Connection conn;     
            // 2. Connect to your DB
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // 3. Indicate a notice of successful connection
            System.out.println("Connection Successful");
            // 4. Prepare our INSERT Statement
            
            PreparedStatement pstmt = conn.prepareStatement("SELECT MAX(transferId) AS latestId FROM transfers");
            // 5. Supply the statement with values
            // 6. Execute the SQL Statement
            ResultSet rs = pstmt.executeQuery();   
            // 7. Get the results
            int acqId = 0;
            if (rs.next()) {
                acqId = rs.getInt("latestId")+1;
            }
            pstmt = conn.prepareStatement("INSERT INTO transfers VALUES (?, ?, ?, ?, ?, ?, 0)");                    

            // 5. Supply the statement with values
            pstmt.setInt(1, acqId);
            pstmt.setInt(2, playerId);
            pstmt.setInt(3, buyerId);
            pstmt.setInt(4, sellerId);
            pstmt.setDouble(5, amount);
            pstmt.setString(6, acqDate);

            // 6. Execute the SQL Statement
            pstmt.executeUpdate();    
            
            
            // add to contracts
            pstmt = conn.prepareStatement("SELECT MAX(contractId) AS latestId FROM contracts");
            rs = pstmt.executeQuery();
            int contractId = 0;
            if (rs.next()){
                contractId = rs.getInt("latestId")+1;
            }
            pstmt = conn.prepareStatement("INSERT INTO contracts VALUES (?, ?, ?, ?, ?, ?, 0)");            
            pstmt.setInt(1, contractId );
            pstmt.setInt(2, playerId);
            pstmt.setInt(3, buyerId);
            pstmt.setString(4, startDate);
            pstmt.setString(5, endDate);
            pstmt.setDouble(6, salary);
            pstmt.executeUpdate();
            
            // add to careers
            pstmt = conn.prepareStatement("SELECT careerId FROM careers WHERE playerId = ? AND clubId = ?");
            pstmt.setInt(1, playerId);
            pstmt.setInt(2, buyerId);
            rs = pstmt.executeQuery();
            if (rs.next() == true){
                int careerId = rs.getInt("careerId");
                pstmt = conn.prepareStatement("UPDATE careers SET mostRecentContractId = ? WHERE careerId = ?");
                pstmt.setInt(1, contractId);
                pstmt.setInt(2, careerId);
                pstmt.executeUpdate();

            } else {

                pstmt = conn.prepareStatement("SELECT MAX(careerId) AS latestId FROM careers");
                rs = pstmt.executeQuery();
                int careerId = 0;
                if (rs.next()){
                    careerId = rs.getInt("latestId")+1;
                }
                pstmt = conn.prepareStatement("INSERT INTO careers VALUES (?, ?, ?, ?, ?, ?, ?)");            
                pstmt.setInt(1, careerId);
                pstmt.setInt(2, playerId);
                pstmt.setInt(3, buyerId);
                pstmt.setInt(4, contractId);
                pstmt.setInt(5, 0);
                pstmt.setInt(6, 0);
                pstmt.setInt(7, 0);
                pstmt.executeUpdate();
            
            }
            // update old contract
            pstmt = conn.prepareStatement("SELECT contractId FROM contracts WHERE playerId = ? AND clubId = ? AND dateEnd = (SELECT MAX(dateEnd) FROM contracts WHERE playerId = ? AND clubId = ?)");
            pstmt.setInt(1, playerId);
            pstmt.setInt(2, sellerId);
            pstmt.setInt(3, playerId);
            pstmt.setInt(4, sellerId);
            rs = pstmt.executeQuery();
            int oldContractId = 0;
            if (rs.next()){
                oldContractId = rs.getInt("contractId");
            }
            pstmt = conn.prepareStatement("UPDATE contracts SET dateEnd = ? WHERE contractId = ?");
            pstmt.setString(1, startDate);
            pstmt.setInt(2, oldContractId);
            pstmt.executeUpdate();
            
            
            rs.close();
            pstmt.close();
            conn.close();
            return 1;
        } catch (SQLException e) {
            e.printStackTrace();  
            return 0;
        }
    }
    public Integer getAcqLen(){
        return acqIds.size();
    }
    
    public Integer getAcqIdAt(int i){
        return acqIds.get(i);
    }
    public String getSellerNameAt (int i){
        return sellerNames.get(i);
    }
    
    public String getAmountFormattedAt(int i){
        return amountsFormatted.get(i);
    }
    
    public String getAcqDateAt(int i){
        return acqDates.get(i);
    }
    
    public Integer getProfileIdAt(int i){
        return profileIds.get(i);
    }
    
    public String getPlayerNameAt(int i){
        return playerNames.get(i);
    }
    
    public Integer getClubIdAt(int i){
        return clubIds.get(i);
    }
    
    public String getClubNameAt(int i){
        return clubNames.get(i);
    }
    
    public Integer getProfileLen(){
        return profileIds.size();
    }
    
    public Integer getClubLen(){
        return clubIds.size();
    }
    
    public Integer getAcqId(){
        return acqId;
    }
    
    public Integer getSellerIdAt(int i){
        return sellerIds.get(i);
    }
    
    public Integer getSellerLen(){
        return sellerIds.size();
    }
    
    public Integer getPlayerId(){
        return playerId;
    }
    
    public boolean getIsDeletedAt(int i){
        return isDeleteds.get(i);
    }
    
    public void setPlayerId(int id){
        playerId = id;
    }
    
    public void setSellerId(int id){
        sellerId = id;
    }
    
    public void setBuyerId(int id){
        buyerId = id;
    }
    
    public void setAmount(double amnt){
        amount = amnt;
    }
    
    public void setAcqDate(String d){
        acqDate = d;
    }
    
    public void setSalary(double sal){
        salary = sal;
    }
    
    public void setStartDate(String d){
        startDate = d;
    }
    
    public void setEndDate(String d){
        endDate = d;
    }
    
    public void setAcqId (int i){
        acqId = i;
    }
}
