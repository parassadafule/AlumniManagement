package DAO;
import java.sql.*;

import Entities.Users;
public class UserDao {
	private Connection con;

	public UserDao(Connection con) {
		super();
		this.con = con;
	}
	
	public Users getUsernameAndPassword(String username, String password) {
		Users user = null;
		try {
			String query = "select * from users where username=? and password=?";
			PreparedStatement pstmt = con.prepareStatement(query);
			
			pstmt.setString(1, username);
			pstmt.setString(2, password);
			
			ResultSet set = pstmt.executeQuery();
			
			if(set.next()) {
				user = new Users();
				
				user.setUsername(set.getString("username"));
				user.setPassword(set.getString("password"));
				user.setUser_type(set.getString("user_type"));
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
		return user;
	}
	
}
