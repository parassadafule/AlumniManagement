package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Entities.Alumni;

public class AlumniDao {
	private Connection con;

	public AlumniDao(Connection con) {
		super();
		this.con = con;
	}
	
	public Alumni getAlumniData(String username) {
		Alumni alumni= null;
		try {
			String query = "select * from alumni where alumni_username=?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, username);
			
			ResultSet set = pstmt.executeQuery();
			
			if(set.next()) {
				alumni = new Alumni();				
				alumni.setAlumni_username(set.getString("alumni_username"));
				alumni.setAlumni_email(set.getString("alumni_email"));
				alumni.setAlumni_name(set.getString("alumni_name"));
				alumni.setAlumni_department(set.getString("alumni_department"));
				alumni.setAlumni_mobile(set.getString("alumni_mobile"));
				alumni.setAlumni_graduated_year(set.getInt("alumni_graduated_year"));
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return alumni;
	}
	
	public boolean updateAlumni(String username, String name, String email, String mobile, String department, int graduated_year) {
		boolean updated = false;
		try {
			String query = "UPDATE alumni SET alumni_name = ?, alumni_email = ?, alumni_mobile = ?, alumni_department = ?, alumni_graduated_year = ? WHERE alumni_username = ?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setString(3, mobile);
			pstmt.setString(4, department);
			pstmt.setInt(5, graduated_year);
			pstmt.setString(6, username);
			
			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				updated = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return updated;
	}
	
	public ArrayList<Alumni> getAllAlumni() {
		ArrayList<Alumni> alumniList = new ArrayList<>();
		try {
			String query = "select * from alumni";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			ResultSet set = pstmt.executeQuery();
			
			while(set.next()) {
				Alumni alumni = new Alumni();				
				alumni.setAlumni_username(set.getString("alumni_username"));
				alumni.setAlumni_email(set.getString("alumni_email"));
				alumni.setAlumni_name(set.getString("alumni_name"));
				alumni.setAlumni_department(set.getString("alumni_department"));
				alumni.setAlumni_mobile(set.getString("alumni_mobile"));
				alumni.setAlumni_graduated_year(set.getInt("alumni_graduated_year"));
				alumniList.add(alumni);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return alumniList;
	}
}
