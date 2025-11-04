package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.JobDao;
import Helper.ConnectionProvider;

@WebServlet("/DeleteJob")
public class DeleteJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteJobServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int job_id = Integer.parseInt(request.getParameter("job_id"));

		JobDao jobDao = new JobDao(ConnectionProvider.getConnection());
		boolean success = jobDao.deleteJob(job_id);

		if (success) {
			response.sendRedirect("Jobs.jsp?status=delete_success");
		} else {
			response.sendRedirect("Jobs.jsp?status=delete_fail");
		}
	}

}