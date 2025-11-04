package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.AlumniDao;
import Entities.Alumni;
import Helper.ConnectionProvider;

@WebServlet("/UpdateAlumniProfile")
public class UpdateAlumniProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateAlumniProfileServlet() {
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
		int graduated_year = Integer.parseInt(request.getParameter("graduated_year"));

		AlumniDao alumniDao = new AlumniDao(ConnectionProvider.getConnection());
		boolean success = alumniDao.updateAlumni(username, name, email, mobile, department, graduated_year);

		if (success) {
			// Update session with new data
			Alumni updatedAlumni = alumniDao.getAlumniData(username);
			request.getSession().setAttribute("currentAlumni", updatedAlumni);
			response.sendRedirect("AlumniProfilePage.jsp?status=success");
		} else {
			response.sendRedirect("AlumniProfilePage.jsp?status=fail");
		}
	}

}