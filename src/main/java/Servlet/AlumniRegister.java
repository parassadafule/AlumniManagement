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


@WebServlet("/AlumniRegister")
public class AlumniRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public AlumniRegister() {
        super();
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String department = request.getParameter("department");
        String gradYear = request.getParameter("grad_year");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // SQL query to insert data
        String insertQuery = "INSERT INTO alumni(alumni_name, alumni_mobile ,alumni_department ,alumni_graduated_year, alumni_email, alumni_username, alumni_password) VALUES (?, ?, ?, ?, ?, ?, ?)";

        Connection connection = null;
        PreparedStatement statement = null;
        PreparedStatement checkStmt = null;
        ResultSet rs = null;

        try {
            // Get connection from ConnectionProvider
            connection = ConnectionProvider.getConnection();

            // Check if username already exists
            String checkUsernameQuery = "SELECT COUNT(*) FROM alumni WHERE alumni_username = ?";
            checkStmt = connection.prepareStatement(checkUsernameQuery);
            checkStmt.setString(1, username);
            rs = checkStmt.executeQuery();

            if (rs.next() && rs.getInt(1) > 0) {
                // If username already exists, set error message
                request.setAttribute("status", "Username is already registered.");
                forwardToPage(request, response, "Register.jsp");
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

            if (rowsInserted > 0) {
                // Registration successful
                request.setAttribute("status", "Registration successful! Please log in.");
                forwardToPage(request, response, "Login.jsp");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("status", "Database error occurred.");
            forwardToPage(request, response, "Register.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("status", "Something went wrong. Please try again.");
            forwardToPage(request, response, "Register.jsp");
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (checkStmt != null) checkStmt.close();
                if (statement != null) statement.close();
                // Note: Don't close connection as it's managed by ConnectionProvider
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
	}
	
	private void forwardToPage(HttpServletRequest request, HttpServletResponse response, String page)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher(page);
        dispatcher.forward(request, response);
    }

}
