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
	private int clubId;
	private java.sql.Date dateStart;
	private java.sql.Date dateEnd;
	private double salary;

	private ArrayList<Integer> contractIdList = new ArrayList<>();
	private ArrayList<Integer> playerIdList = new ArrayList<>();
	private ArrayList<Integer> clubIdList = new ArrayList<>();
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

	public int getClubId () {
            return this.clubId;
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

        public ArrayList<Integer> getClubIdList () {
            return this.clubIdList;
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
        
//        public void setContractId (int contractId) {
//            this.contractId = contractId;
//        }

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

