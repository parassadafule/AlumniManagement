package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Entities.Student;

public class StudentDao {
	private Connection con;

	public StudentDao(Connection con) {
		super();
		this.con = con;
	}
	
	public Student getUserData(String username) {
		Student student = null;
		try {
			String query = "select * from students where student_username=?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, username);
			
			ResultSet set = pstmt.executeQuery();
			
			if(set.next()) {
				student = new Student();				
				student.setStudent_username(set.getString("student_username"));
				student.setStudent_email(set.getString("student_email"));
				student.setStudent_name(set.getString("student_name"));
				student.setStudent_department(set.getString("student_department"));
				student.setStudent_mobile(set.getString("student_mobile"));
				student.setStudent_graduation_year(set.getInt("student_graduation_year"));
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return student;
	}
	
	public boolean updateStudent(String username, String name, String email, String mobile, String department, int graduation_year) {
		boolean updated = false;
		try {
			String query = "UPDATE students SET student_name = ?, student_email = ?, student_mobile = ?, student_department = ?, student_graduation_year = ? WHERE student_username = ?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setString(3, mobile);
			pstmt.setString(4, department);
			pstmt.setInt(5, graduation_year);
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
}
