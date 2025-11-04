package Helper;

import java.sql.*;
import java.io.*;
import java.util.Properties;

public class ConnectionProvider {

	public static Connection con;

	public static Connection getConnection() {
		try {

			if(con == null || con.isClosed()) {
				try {
					Class.forName("com.mysql.cj.jdbc.Driver");
					System.out.println("MySQL JDBC Driver loaded successfully");
				} catch (ClassNotFoundException e) {
					System.err.println("MySQL JDBC Driver not found! Please add mysql-connector-java-*.jar to WEB-INF/lib");
					System.err.println("Download from: https://dev.mysql.com/downloads/connector/j/");
					throw new RuntimeException("MySQL JDBC Driver not found", e);
				}

				Properties props = new Properties();

				InputStream input = null;

				try {
					input = ConnectionProvider.class.getClassLoader().getResourceAsStream("db.properties");
					if (input != null) {
						props.load(input);
						System.out.println("Loaded db.properties from classpath");
					} else {
						System.out.println("db.properties not found in classpath");
					}
				} catch (Exception e) {
					System.out.println("Could not load from classpath: " + e.getMessage());
				} finally {
					if (input != null) input.close();
				}

				// Method 2:
				if (props.isEmpty()) {
					try {
						String classesPath = ConnectionProvider.class.getClassLoader().getResource("").getPath();
						File propFile = new File(classesPath + "db.properties");
						if (propFile.exists()) {
							System.out.println("Found db.properties at: " + propFile.getAbsolutePath());
							input = new FileInputStream(propFile);
							props.load(input);
							System.out.println("Loaded db.properties from WEB-INF/classes");
						} else {
							System.out.println("db.properties not found at: " + propFile.getAbsolutePath());
						}
					} catch (Exception e) {
						System.out.println("Could not load from WEB-INF/classes: " + e.getMessage());
					} finally {
						if (input != null) input.close();
					}
				}

				// Method 3: Try development source path (for Eclipse development)
				if (props.isEmpty()) {
					try {
						File propFile = new File("src/main/resources/db.properties");
						if (propFile.exists()) {
							System.out.println("Found db.properties at: " + propFile.getAbsolutePath());
							input = new FileInputStream(propFile);
							props.load(input);
							System.out.println("Loaded db.properties from development source path");
						} else {
							System.out.println("db.properties not found at development source path");
						}
					} catch (Exception e) {
						System.out.println("Could not load from development source path: " + e.getMessage());
					} finally {
						if (input != null) input.close();
					}
				}

				// Method 4: Last resort - check if file exists anywhere and provide helpful error
				if (props.isEmpty()) {
					System.out.println("CRITICAL: db.properties not found in any expected location!");
					System.out.println("Please ensure:");
					System.out.println("1. db.properties exists in src/main/resources/");
					System.out.println("2. For deployed apps, ensure resources are copied to WEB-INF/classes/");
					System.out.println("3. Copy db.properties.template to db.properties and update credentials");
					System.out.println("");
					System.out.println("Current working directory: " + System.getProperty("user.dir"));
					System.out.println("Classpath resource path: " + ConnectionProvider.class.getClassLoader().getResource(""));


					throw new RuntimeException("Database configuration file (db.properties) not found. Please create it from db.properties.template");
				}

				String url = props.getProperty("db.url", "jdbc:mysql://localhost:3306/alumni?useSSL=false&serverTimezone=UTC");
				String username = props.getProperty("db.username", "root");
				String password = props.getProperty("db.password", "");

				System.out.println("Connecting to database with URL: " + url);
				System.out.println("Username: " + username);

				//create a connection..
				con = DriverManager.getConnection(url, username, password);
				System.out.println("Database connection established successfully!");
			}

		}catch(Exception e) {
			System.err.println("Error establishing database connection: " + e.getMessage());
			e.printStackTrace();
		}
		return con;
	}

	// Method to test connection
	public static boolean testConnection() {
		Connection testCon = getConnection();
		if (testCon != null) {
			try {
				return !testCon.isClosed();
			} catch (SQLException e) {
				return false;
			}
		}
		return false;
	}
	
}