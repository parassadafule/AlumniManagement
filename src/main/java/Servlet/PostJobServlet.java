package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.JobDao;
import Entities.Job;
import Helper.ConnectionProvider;

@WebServlet("/PostJob")
public class PostJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public PostJobServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String title = request.getParameter("title");
		String company = request.getParameter("company");
		String description = request.getParameter("description");
		String location = request.getParameter("location");
		String posted_by_username = request.getParameter("posted_by_username");
		String posted_date = request.getParameter("posted_date");
		String apply_link = request.getParameter("apply_link");

		Job job = new Job(title, company, description, location, posted_by_username, posted_date, apply_link);

		JobDao jobDao = new JobDao(ConnectionProvider.getConnection());
		boolean success = jobDao.addJob(job);

		if (success) {
			response.sendRedirect("Jobs.jsp?status=success");
		} else {
			response.sendRedirect("Jobs.jsp?status=fail");
		}
	}

}