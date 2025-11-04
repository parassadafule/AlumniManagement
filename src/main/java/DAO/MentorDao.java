package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import Entities.MentorProgram;

public class MentorDao {
	private Connection con;

	public MentorDao(Connection con) {
		super();
		this.con = con;
	}
	
	public MentorProgram getProgram(String username) {
		MentorProgram program= null;
		try {
			String query = "select * from mentorship_programs";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			
			ResultSet set = pstmt.executeQuery();
			
			if(set.next()) {
				program = new MentorProgram();				
				program.getMentor_name();
				program.getProgram_name();
				program.getProgram_type();
				program.getProgram_location();
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return program;
	}
	
	public ArrayList<MentorProgram> getAllPrograms(){
		ArrayList<MentorProgram> list = new ArrayList();
		
		try {
			String q = "select * from mentorship_programs";
			Statement st = this.con.createStatement();
			ResultSet set = st.executeQuery(q);
			while(set.next()) {
				String mentor_name = set.getString("mentor_name");
				String program_name = set.getString("program_name");
				String program_type = set.getString("program_type");
				String program_location = set.getString("program_location");
				MentorProgram c = new MentorProgram(mentor_name, program_name, program_type, program_location);
				list.add(c);
			
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	public boolean addProgram(MentorProgram program) {
		boolean added = false;
		try {
			String query = "INSERT INTO mentorship_programs(mentor_name, program_name, program_type, program_location) VALUES (?, ?, ?, ?)";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, program.getMentor_name());
			pstmt.setString(2, program.getProgram_name());
			pstmt.setString(3, program.getProgram_type());
			pstmt.setString(4, program.getProgram_location() != null ? program.getProgram_location() : "Online");
			
			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				added = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return added;
	}
}
