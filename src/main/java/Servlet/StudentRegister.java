package Servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import Helper.ConnectionProvider;

@WebServlet("/StudentRegister")
public class StudentRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public StudentRegister() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String department = request.getParameter("department");
		String gradYear = request.getParameter("grad_year");
		String username = request.getParameter("username");
		String password = request.getParameter("password");

		// SQL query to insert data
		String insertQuery = "INSERT INTO students(student_name, student_mobile ,student_department ,student_graduation_year, student_email, student_username, student_password) VALUES (?, ?, ?, ?, ?, ?, ?)";
		String insertUserQuery = "INSERT INTO users(username, password, user_type) VALUES (?, ?, ?)";

		Connection connection = null;
		PreparedStatement statement = null;
		PreparedStatement userStatement = null;
		ResultSet rs = null;

		try {
			// Get connection from ConnectionProvider
			connection = ConnectionProvider.getConnection();

			// Check if username already exists
			String checkUsernameQuery = "SELECT COUNT(*) FROM students WHERE student_username = ?";
			PreparedStatement checkStmt = connection.prepareStatement(checkUsernameQuery);
			checkStmt.setString(1, username);
			rs = checkStmt.executeQuery();

			if (rs.next() && rs.getInt(1) > 0) {
				// If username already exists, set error message
				request.setAttribute("status", "Username is already registered.");
				RequestDispatcher dispatcher = request.getRequestDispatcher("Register.jsp");
				dispatcher.forward(request, response);
				return;
			}

			// Prepare and execute query to insert new user
			statement = connection.prepareStatement(insertQuery);
			statement.setString(1, name);
			statement.setString(2, mobile);
			statement.setString(3, department);
			statement.setString(4, gradYear);
			statement.setString(5, email);
			statement.setString(6, username);
			statement.setString(7, password);

			int rowsInserted = statement.executeUpdate();

			// Insert into users table
			userStatement = connection.prepareStatement(insertUserQuery);
			userStatement.setString(1, username);
			userStatement.setString(2, password);
			userStatement.setString(3, "student");

			int userRowsInserted = userStatement.executeUpdate();

			if (rowsInserted > 0 && userRowsInserted > 0) {
				// Registration successful
				request.setAttribute("status", "Registration successful! Please log in.");
				RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
				dispatcher.forward(request, response);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			request.setAttribute("status", "Database error occurred.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("Register.jsp");
			dispatcher.forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("status", "Something went wrong. Please try again.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("Register.jsp");
			dispatcher.forward(request, response);
		} finally {
			// Close resources (don't close connection as it's managed by ConnectionProvider)
			try {
				if (rs != null)
					rs.close();
				if (statement != null)
					statement.close();
				if (userStatement != null)
					userStatement.close();
			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
	}

}