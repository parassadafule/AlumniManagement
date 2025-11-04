package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.StudentDao;
import Entities.Student;
import Helper.ConnectionProvider;

@WebServlet("/UpdateStudentProfile")
public class UpdateStudentProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateStudentProfileServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// Prevent caching to avoid back button issues
		response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		response.setHeader("Pragma", "no-cache");
		response.setDateHeader("Expires", 0);
		
		String username = request.getParameter("username");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String department = request.getParameter("department");
		int graduation_year = Integer.parseInt(request.getParameter("graduation_year"));

		StudentDao studentDao = new StudentDao(ConnectionProvider.getConnection());
		boolean success = studentDao.updateStudent(username, name, email, mobile, department, graduation_year);

		if (success) {
			// Update session with new data
			Student updatedStudent = studentDao.getUserData(username);
			request.getSession().setAttribute("currentStudent", updatedStudent);
			response.sendRedirect("StudentProfilePage.jsp?status=success");
		} else {
			response.sendRedirect("StudentProfilePage.jsp?status=fail");
		}
	}

}