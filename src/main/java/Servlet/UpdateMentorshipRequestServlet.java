package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.MentorshipDao;
import Helper.ConnectionProvider;

@WebServlet("/UpdateMentorshipRequest")
public class UpdateMentorshipRequestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateMentorshipRequestServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int request_id = Integer.parseInt(request.getParameter("request_id"));
		String status = request.getParameter("status");

		MentorshipDao mentorshipDao = new MentorshipDao(ConnectionProvider.getConnection());
		boolean success = mentorshipDao.updateRequestStatus(request_id, status);

		if (success) {
			response.sendRedirect("Mentorship.jsp?status=success&action=" + status);
		} else {
			response.sendRedirect("Mentorship.jsp?status=fail");
		}
	}

}