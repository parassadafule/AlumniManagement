package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.JobDao;
import Helper.ConnectionProvider;

@WebServlet("/UpdateJob")
public class UpdateJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateJobServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int job_id = Integer.parseInt(request.getParameter("job_id"));
		String title = request.getParameter("title");
		String company = request.getParameter("company");
		String description = request.getParameter("description");
		String location = request.getParameter("location");
		String apply_link = request.getParameter("apply_link");

		JobDao jobDao = new JobDao(ConnectionProvider.getConnection());
		boolean success = jobDao.updateJob(job_id, title, company, description, location, apply_link);

		if (success) {
			response.sendRedirect("Jobs.jsp?status=update_success");
		} else {
			response.sendRedirect("Jobs.jsp?status=update_fail");
		}
	}

}