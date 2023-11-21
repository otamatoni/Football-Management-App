/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package footballApp;

/**
 *
 * @author ccslearner
 */
import java.util.*;
import java.sql.*;

public class Contracts {

	private int contractId;
	private int playerId;
        private String playerName;
	private int clubId;
        private String clubName;
	private java.sql.Date dateStart;
	private java.sql.Date dateEnd;
	private double salary;

	private ArrayList<Integer> contractIdList = new ArrayList<>();
	private ArrayList<Integer> playerIdList = new ArrayList<>();
        private ArrayList<String> playerNameList = new ArrayList<>();
	private ArrayList<Integer> clubIdList = new ArrayList<>();
        private ArrayList<String> clubNameList = new ArrayList<>();
	private ArrayList<java.sql.Date> dateStartList = new ArrayList<>();
	private ArrayList<java.sql.Date> dateEndList = new ArrayList<>();
	private ArrayList<Double> salaryList = new ArrayList<>();

	public Contracts () {}

	public int getContractId () {
            return this.contractId;
	}

	public int getPlayerId () {
            return this.playerId;
	}
        
        public String getPlayerName() {
            return this.playerName;
        }

	public int getClubId () {
            return this.clubId;
	}
        
        public String getClubName () {
            return this.clubName;
        }

	public java.sql.Date getDateStart () {
            return this.dateStart;
        }

        public java.sql.Date getDateEnd () {
            return this.dateEnd;
        }

        public double getSalary () {
            return this.salary;
        }

        public ArrayList<Integer> getContractIdList () {
            return this.contractIdList;
        }

        public ArrayList<Integer> getPlayerIdList () {
            return this.playerIdList;
        }
        
        public ArrayList<String> getPlayerNameList() {
            return this.playerNameList;
        }

        public ArrayList<Integer> getClubIdList () {
            return this.clubIdList;
        }
        
        public ArrayList<String> getClubNameList() {
            return this.clubNameList;
        }

        public ArrayList<java.sql.Date> getDateStartList() {
            return this.dateStartList;
        }

        public ArrayList<java.sql.Date> getDateEndList() {
            return this.dateEndList;
        }

        public ArrayList<Double> getSalaryList () {
            return this.salaryList;
        }
        
        public void setContractId (int contractId) {
            this.contractId = contractId;
        }

        public void setPlayerId (int playerId) {
            this.playerId = playerId;
        }

        public void setClubId (int clubId) {
            this.clubId = clubId;
        }

        public void setDateStart (java.sql.Date dateStart) {
            this.dateStart = dateStart;
        }

        public void setDateEnd (java.sql.Date dateEnd) {
            this.dateEnd = dateEnd;
        }

        public void setSalary (double salary) {
            this.salary = salary;
        }

        // Returns the string "Create Contract Success!", without quotes if successful;
        // Otherwise, it returns the raised exception's error message.
        public String createContract () {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

                PreparedStatement ps = conn.prepareStatement("SELECT MAX(contractId) + 1 AS nextId FROM contracts");
                ResultSet rst = ps.executeQuery();

                while (rst.next()) {
                    this.contractId = rst.getInt("nextId");
                }
                
                ps = conn.prepareStatement("INSERT INTO contracts (contractId, playerId, clubId, dateStart, dateEnd, salary) VALUE (?, ?, ?, ?, ?, ?)");
                ps.setInt(1, this.contractId);
                ps.setInt(2, this.playerId);
                ps.setInt(3, this.clubId);
                ps.setDate(4, this.dateStart);
                ps.setDate(5, this.dateEnd);
                ps.setDouble(6, this.salary);
                
                ps.executeUpdate();
                
                ps.close();
                conn.close();
                
                return "Create Contract Success!";

            } catch (Exception e) {
                return e.getMessage();
            }
        }
        
        public boolean checkForOverlap () {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                PreparedStatement ps = conn.prepareStatement("SELECT COUNT(contractId) AS contractsCount FROM contracts WHERE ((dateStart <= ? OR dateEnd >= ? OR dateStart <= ? OR dateEnd >= ?) AND playerId = ? AND clubId = ?) GROUP BY contractId");
                ps.setDate(1, this.dateStart);
                ps.setDate(2, this.dateStart);
                ps.setDate(3, this.dateEnd);
                ps.setDate(4, this.dateEnd);
                ps.setInt(5, this.playerId);
                ps.setInt(6, this.clubId);
                ResultSet rst = ps.executeQuery();
                String numContractOverlap = null;
                while (rst.next()) {
                    numContractOverlap = rst.getString("contractsCount");
                }
                
                if (numContractOverlap == null) {
                    return false;
                } else {
                    return true;
                }
                
            } catch (Exception e) {
                return true;
            }
        }
        
        public String createContractWithChecking () {
            if (this.checkForOverlap()) {
                return "Overlapping dates detected!";
            }
            
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

                PreparedStatement ps = conn.prepareStatement("SELECT MAX(contractId) + 1 AS nextId FROM contracts");
                ResultSet rst = ps.executeQuery();

                while (rst.next()) {
                    this.contractId = rst.getInt("nextId");
                }
                
                ps = conn.prepareStatement("INSERT INTO contracts (contractId, playerId, clubId, dateStart, dateEnd, salary) VALUE (?, ?, ?, ?, ?, ?)");
                ps.setInt(1, this.contractId);
                ps.setInt(2, this.playerId);
                ps.setInt(3, this.clubId);
                ps.setDate(4, this.dateStart);
                ps.setDate(5, this.dateEnd);
                ps.setDouble(6, this.salary);
                
                ps.executeUpdate();
                
                ps.close();
                conn.close();
                
                return "Create Contract Success!";

            } catch (Exception e) {
                return e.getMessage();
            }
        }
            
        
        public void getContractIds() {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT contractId FROM contracts");

                ResultSet rst = ps.executeQuery();
                
                this.contractIdList.clear();
                
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");

                    this.contractIdList.add(this.contractId);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }
        
        public void getContracts () {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT contractId, CONCAT(p.firstName,' ', p.lastName) AS playerName, cl.clubName, c.dateStart, c.dateEnd, c.salary FROM contracts c JOIN profiles p ON c.playerId = p.profileId JOIN clubs cl ON c.clubId = cl.clubId");

                ResultSet rst = ps.executeQuery();
                
                this.contractIdList.clear();
                this.playerNameList.clear();
                this.clubNameList.clear();
                this.dateStartList.clear();
                this.dateEndList.clear();
                this.salaryList.clear();
                
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");
                    this.playerName = rst.getString("playerName");
                    this.clubName = rst.getString("clubName");
                    this.dateStart = rst.getDate("dateStart");
                    this.dateEnd = rst.getDate("dateEnd");
                    this.salary = rst.getDouble("salary");

                    this.contractIdList.add(this.contractId);
                    this.playerNameList.add(this.playerName);
                    this.clubNameList.add(this.clubName);
                    this.dateStartList.add(this.dateStart);
                    this.dateEndList.add(this.dateEnd);
                    this.salaryList.add(this.salary);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }
        
        public void getContract () {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT contractId, CONCAT(p.firstName,' ', p.lastName) AS playerName, cl.clubName, c.dateStart, c.dateEnd, c.salary FROM contracts c JOIN profiles p ON c.playerId = p.profileId JOIN clubs cl ON c.clubId = cl.clubId");

                ResultSet rst = ps.executeQuery();
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");
                    this.playerName = rst.getString("playerName");
                    this.clubName = rst.getString("clubName");
                    this.dateStart = rst.getDate("dateStart");
                    this.dateEnd = rst.getDate("dateEnd");
                    this.salary = rst.getDouble("salary");
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }
        
        public String deleteContract() {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");
                
                this.getContract();

                PreparedStatement ps = conn.prepareStatement("SELECT careerId FROM careers WHERE mostRecentContractId = ? GROUP BY careerId");
                ps.setInt(1, this.contractId);
                String careerId = null;

                ResultSet rst = ps.executeQuery();
                while(rst.next()) {
                    careerId = rst.getString("careerId");
                }
                
                if (careerId == null) {
                    ps = conn.prepareStatement("DELETE FROM contracts WHERE contractId = ?");
                    ps.setInt(1, this.contractId);  
                    ps.executeUpdate();
                    ps.close();
                    conn.close();
                    return "Delete Contract Successful!";
                }
                else {
                    ps = conn.prepareStatement("SELECT contractId FROM contracts WHERE (contractId != ? AND playerId = ? AND clubId = ?) ORDER BY dateStart DESC LIMIT 1");
                    ps.setInt(1, this.contractId);
                    ps.setInt(2, this.playerId);
                    ps.setInt(3, this.clubId);
                    
                    String nextMostRecentContractId = null;
                    rst = ps.executeQuery();
                    while(rst.next()) {
                        nextMostRecentContractId = rst.getString("contractId");
                    }
                    
                    if (nextMostRecentContractId == null) {
                        ps = conn.prepareStatement("DELETE FROM careers WHERE mostRecentContractId = ?");
                        ps.setInt(1, this.contractId);
                    } else {
                        ps = conn.prepareStatement("UPDATE contracts SET mostRecentContractId = ? WHERE mostRecentContractId = ?");
                        ps.setInt(1, Integer.parseInt(nextMostRecentContractId));
                        ps.setInt(2, this.contractId);
                    }
                    
                    ps.executeUpdate();
                }
                
                ps.close();
                conn.close();
                return "Delete Contract Successful!";
            }

            catch (Exception e){
                return e.getMessage();
            }
        }
        
        public static void main (String[] args) {
            Contracts c = new Contracts();
            
            c.setPlayerId(9090);
            c.setClubId(8019);
            c.setDateStart(new java.sql.Date(0));
            c.setDateEnd(new java.sql.Date(10000000));
            c.setSalary(1372.01);
            
            String s = c.createContract();
            System.out.println(s);
        }

}

