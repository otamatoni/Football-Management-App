/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package footballManagement;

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
    private boolean isDeleted;
        private int year;
        private String monthAndYear;
        private double sumSalary;

	private ArrayList<Integer> contractIdList = new ArrayList<>();
	private ArrayList<Integer> playerIdList = new ArrayList<>();
        private ArrayList<String> playerNameList = new ArrayList<>();
	private ArrayList<Integer> clubIdList = new ArrayList<>();
        private ArrayList<String> clubNameList = new ArrayList<>();
	private ArrayList<java.sql.Date> dateStartList = new ArrayList<>();
	private ArrayList<java.sql.Date> dateEndList = new ArrayList<>();
	private ArrayList<Double> salaryList = new ArrayList<>();
    private ArrayList<Boolean> isDeletedList = new ArrayList<>();
        private ArrayList<Integer> yearList = new ArrayList<>();
        private ArrayList<String> monthAndYearList = new ArrayList<>();
        private ArrayList<Double> sumSalaryList = new ArrayList<>();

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

        public boolean getIsDeleted () {
            return this.isDeleted;
        }

        public ArrayList<Boolean> getIsDeletedList() {
            return this.isDeletedList;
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
        
        public ArrayList<Integer> getYearList () {
            return this.yearList;
        }
        
        public ArrayList<String> getMonthAndYearList () {
            return this.monthAndYearList;
        }
        
        public ArrayList<Double> getSumSalaryList() {
            return this.sumSalaryList;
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

        public void setIsDeleted (boolean isDeleted) {
            this.isDeleted = isDeleted;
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
                
                ps = conn.prepareStatement("INSERT INTO contracts (contractId, playerId, clubId, dateStart, dateEnd, salary, isDeleted) VALUE (?, ?, ?, ?, ?, ?, ?)");
                ps.setInt(1, this.contractId);
                ps.setInt(2, this.playerId);
                ps.setInt(3, this.clubId);
                ps.setDate(4, this.dateStart);
                ps.setDate(5, this.dateEnd);
                ps.setDouble(6, this.salary);
                ps.setBoolean(7, false);
                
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
                PreparedStatement ps = conn.prepareStatement("SELECT COUNT(contractId) AS contractsCount FROM contracts WHERE (((dateStart <= ? AND dateEnd >= ?) OR (dateStart <= ? AND dateEnd >= ?)) AND playerId = ? AND clubId = ?) GROUP BY contractId");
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
                
                if (numContractOverlap == null || numContractOverlap.isEmpty() || numContractOverlap.trim().isEmpty() || numContractOverlap.equals("0")) {
                    return false;
                } else {
                    return true;
                }
                
            } catch (Exception e) {
                return true;
            }
        }
        
        public boolean checkForOverlapWithException () {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                PreparedStatement ps = conn.prepareStatement("SELECT COUNT(contractId) AS contractsCount FROM contracts WHERE (((dateStart <= ? AND dateEnd >= ?) OR (dateStart <= ? AND dateEnd >= ?)) AND playerId = ? AND clubId = ? AND contractId != ? ) GROUP BY contractId");
                ps.setDate(1, this.dateStart);
                ps.setDate(2, this.dateStart);
                ps.setDate(3, this.dateEnd);
                ps.setDate(4, this.dateEnd);
                ps.setInt(5, this.playerId);
                ps.setInt(6, this.clubId);
                ps.setInt(7, this.contractId);
                ResultSet rst = ps.executeQuery();
                String numContractOverlap = null;
                while (rst.next()) {
                    numContractOverlap = rst.getString("contractsCount");
                }
                
                if (numContractOverlap == null || numContractOverlap.isEmpty() || numContractOverlap.trim().isEmpty() || numContractOverlap.equals("0")) {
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
                return "Invalid or overlapping date ranges detected!";
            }
            
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

                PreparedStatement ps = conn.prepareStatement("SELECT MAX(contractId) + 1 AS nextId FROM contracts");
                ResultSet rst = ps.executeQuery();

                while (rst.next()) {
                    this.contractId = rst.getInt("nextId");
                }
                
                ps = conn.prepareStatement("INSERT INTO contracts (contractId, playerId, clubId, dateStart, dateEnd, salary, isDeleted) VALUE (?, ?, ?, ?, ?, ?, ?)");
                ps.setInt(1, this.contractId);
                ps.setInt(2, this.playerId);
                ps.setInt(3, this.clubId);
                ps.setDate(4, this.dateStart);
                ps.setDate(5, this.dateEnd);
                ps.setDouble(6, this.salary);
                ps.setBoolean(7, this.isDeleted);
                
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

                PreparedStatement ps = conn.prepareStatement("SELECT contractId FROM contracts WHERE isDeleted = false ORDER BY contractId");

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

                PreparedStatement ps = conn.prepareStatement("SELECT contractId, CONCAT(p.firstName,' ', p.lastName) AS playerName, cl.clubName, c.dateStart, c.dateEnd, c.salary, c.isDeleted FROM contracts c JOIN profiles p ON c.playerId = p.profileId JOIN clubs cl ON c.clubId = cl.clubId ORDER BY contractId");

                ResultSet rst = ps.executeQuery();
                
                this.contractIdList.clear();
                this.playerNameList.clear();
                this.clubNameList.clear();
                this.dateStartList.clear();
                this.dateEndList.clear();
                this.salaryList.clear();
                this.isDeletedList.clear();
                
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");
                    this.playerName = rst.getString("playerName");
                    this.clubName = rst.getString("clubName");
                    this.dateStart = rst.getDate("dateStart");
                    this.dateEnd = rst.getDate("dateEnd");
                    this.salary = rst.getDouble("salary");
                    this.isDeleted = rst.getBoolean("isDeleted");

                    this.contractIdList.add(this.contractId);
                    this.playerNameList.add(this.playerName);
                    this.clubNameList.add(this.clubName);
                    this.dateStartList.add(this.dateStart);
                    this.dateEndList.add(this.dateEnd);
                    this.salaryList.add(this.salary);
                    this.isDeletedList.add(this.isDeleted);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }
        
        public void getContractsWhereClubId (int clubId) {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT contractId, CONCAT(p.firstName,' ', p.lastName) AS playerName, cl.clubName, c.dateStart, c.dateEnd, c.salary, c.isDeleted FROM contracts c JOIN profiles p ON c.playerId = p.profileId JOIN clubs cl ON c.clubId = cl.clubId WHERE c.clubId = ? ORDER BY contractId");
                ps.setInt(1, clubId);

                ResultSet rst = ps.executeQuery();
                
                this.contractIdList.clear();
                this.playerNameList.clear();
                this.clubNameList.clear();
                this.dateStartList.clear();
                this.dateEndList.clear();
                this.salaryList.clear();
                this.isDeletedList.clear();
                
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");
                    this.playerName = rst.getString("playerName");
                    this.clubName = rst.getString("clubName");
                    this.dateStart = rst.getDate("dateStart");
                    this.dateEnd = rst.getDate("dateEnd");
                    this.salary = rst.getDouble("salary");
                    this.isDeleted = rst.getBoolean("isDeleted");

                    this.contractIdList.add(this.contractId);
                    this.playerNameList.add(this.playerName);
                    this.clubNameList.add(this.clubName);
                    this.dateStartList.add(this.dateStart);
                    this.dateEndList.add(this.dateEnd);
                    this.salaryList.add(this.salary);
                    this.isDeletedList.add(this.isDeleted);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){
                System.out.println(e.getMessage());
            }
        }
        
        public void getYearlyContractReportWhereClubId (int clubId) {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT YEAR(dateEnd) as activeYear, SUM(salary) as sumSalary FROM contracts WHERE (clubId = ? AND isDeleted = false) GROUP BY YEAR(dateEnd) ORDER BY YEAR(dateEnd)");
                ps.setInt(1, clubId);

                ResultSet rst = ps.executeQuery();
                
                this.yearList.clear();
                this.sumSalaryList.clear();
                
                while(rst.next()) {
                    this.year = rst.getInt("activeYear");
                    this.sumSalary = rst.getDouble("sumSalary");

                    this.yearList.add(this.year);
                this.sumSalaryList.add(this.sumSalary);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }   
        
        public void getMonthlyContractReportWhereClubId (int clubId) {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT MONTHNAME(dateEnd) AS activeMonth, MONTH(dateEnd), YEAR(dateEnd) AS activeYear, SUM(salary) AS sumSalary FROM contracts WHERE (clubId = 8004 AND isDeleted = false) GROUP BY MONTHNAME(dateEnd), MONTH(dateEnd), YEAR(dateEnd) ORDER BY YEAR(dateEnd), MONTH(dateEnd)");
                ps.setInt(1, clubId);

                ResultSet rst = ps.executeQuery();
                
                this.monthAndYearList.clear();
                this.sumSalaryList.clear();
                
                while(rst.next()) {
                    this.monthAndYear = rst.getString("activeMonth") + " " + rst.getString("activeYear");
                    this.sumSalary = rst.getDouble("sumSalary");

                    this.monthAndYearList.add(this.monthAndYear);
                    this.sumSalaryList.add(this.sumSalary);
                }

                ps.close();
                conn.close();
            }

            catch (Exception e){

            }
        }   
        
        public void getOverallContractReportWhereClubId (int clubId) {
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps = conn.prepareStatement("SELECT SUM(salary) AS sumSalary FROM contracts WHERE (clubId = ? AND isDeleted = false)");
                ps.setInt(1, clubId);

                ResultSet rst = ps.executeQuery();
                
                this.sumSalaryList.clear();
                
                while(rst.next()) {
                    this.sumSalary = rst.getDouble("sumSalary");

                    this.sumSalaryList.add(this.sumSalary);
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

                PreparedStatement ps = conn.prepareStatement("SELECT contractId, c.playerId, CONCAT(p.firstName,' ', p.lastName) AS playerName, c.clubId, cl.clubName, c.dateStart, c.dateEnd, c.salary FROM contracts c JOIN profiles p ON c.playerId = p.profileId JOIN clubs cl ON c.clubId = cl.clubId WHERE contractId = ?");
                ps.setInt(1, this.contractId);

                ResultSet rst = ps.executeQuery();
                while(rst.next()) {
                    this.contractId = rst.getInt("contractId");
                    this.playerId = rst.getInt("playerId");
                    this.playerName = rst.getString("playerName");
                    this.clubId = rst.getInt("clubId");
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
                
                // this.getContract();

                PreparedStatement ps = conn.prepareStatement("UPDATE contracts SET isDeleted = 1 WHERE contractId = ?");
                // ps.setBoolean(1, true);
                // System.out.println(this.contractId);
                ps.setInt(1, this.contractId);

                ps.executeUpdate();

                // PreparedStatement ps = conn.prepareStatement("SELECT careerId FROM careers WHERE mostRecentContractId = ? GROUP BY careerId");
                // ps.setInt(1, this.contractId);
                // String careerId = null;

                // ResultSet rst = ps.executeQuery();
                // while(rst.next()) {
                //     careerId = rst.getString("careerId");
                // }
                
                // if (careerId == null) {
                //     ps = conn.prepareStatement("DELETE FROM contracts WHERE contractId = ?");
                //     ps.setInt(1, this.contractId);  
                //     ps.executeUpdate();
                //     ps.close();
                //     conn.close();
                //     return "Delete Contract Successful!";
                // }
                // else {
                //     ps = conn.prepareStatement("SELECT contractId FROM contracts WHERE (contractId != ? AND playerId = ? AND clubId = ?) ORDER BY dateStart DESC LIMIT 1");
                //     ps.setInt(1, this.contractId);
                //     ps.setInt(2, this.playerId);
                //     ps.setInt(3, this.clubId);
                    
                //     String nextMostRecentContractId = null;
                //     rst = ps.executeQuery();
                //     while(rst.next()) {
                //         nextMostRecentContractId = rst.getString("contractId");
                //     }
                    
                //     if (nextMostRecentContractId == null) {
                //         ps = conn.prepareStatement("DELETE FROM careers WHERE mostRecentContractId = ?");
                //         ps.setInt(1, this.contractId);
                //     } else {
                //         ps = conn.prepareStatement("UPDATE contracts SET mostRecentContractId = ? WHERE mostRecentContractId = ?");
                //         ps.setInt(1, Integer.parseInt(nextMostRecentContractId));
                //         ps.setInt(2, this.contractId);
                //     }
                    
                //     ps.executeUpdate();
                // }
                
                ps.close();
                conn.close();
                return "Delete Contract Success!";
            }

            catch (Exception e){
                return e.getMessage();
            }
        }
        
        public String updateContract () {
            if (this.checkForOverlapWithException()) {
                return "Overlapping dates detected!";
            }
            
            try {
                Connection conn;
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                // System.out.println("Connection successful.");

                PreparedStatement ps;


                ps = conn.prepareStatement("UPDATE contracts SET playerId = ?, clubId = ?, dateStart = ?, dateEnd = ?, salary = ? WHERE contractId = ?");
                ps.setInt(1, this.playerId);
                ps.setInt(2, this.clubId);
                ps.setDate(3, this.dateStart);
                ps.setDate(4, this.dateEnd);
                ps.setDouble(5, this.salary);
                ps.setInt(6, this.contractId);

                ps.executeUpdate();

                ps.close();
                conn.close();
                return "Update Contract Success!";
            }

            catch (Exception e){
                return e.getMessage();
            }
        }
        
        public static void main (String[] args) {
            Contracts c = new Contracts();
            
//            c.setContractId()
        }

}

