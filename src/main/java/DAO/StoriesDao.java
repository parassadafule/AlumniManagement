package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import Entities.Stories;

public class StoriesDao {
	private Connection con;

	public StoriesDao(Connection con) {
		super();
		this.con = con;
	}
	
	public Stories getStory(String username) {
		Stories story= null;
		try {
			String query = "select * from alumni_stories where alumni_username=?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, username);
			
			ResultSet set = pstmt.executeQuery();
			
			if(set.next()) {
				story = new Stories();				
				story.setAlumni_story(set.getString("alumni_story"));
				story.setAlumni_name(set.getString("alumni_name"));
				story.setAlumni_username(set.getString("alumni_username"));
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return story;
	}
	
	public ArrayList<Stories> getAllCategories(){
		ArrayList<Stories> list = new ArrayList();
		
		try {
			String q = "select * from alumni_stories";
			Statement st = this.con.createStatement();
			ResultSet set = st.executeQuery(q);
			while(set.next()) {
				String alumni_username = set.getString("alumni_username");
				String alumni_name = set.getString("alumni_name");
				String alumni_story = set.getString("alumni_story");
				Stories c = new Stories(alumni_username,alumni_name,alumni_story);
				list.add(c);
			
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	 public boolean updateStory(String username, String newStory) {
	        boolean updated = false;
	        try {
	            String query = "UPDATE alumni_stories SET alumni_story = ? WHERE alumni_username = ?";
	            PreparedStatement pstmt = con.prepareStatement(query);

	            pstmt.setString(1, newStory);
	            pstmt.setString(2, username);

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
