package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.MentorshipDao;
import Entities.MentorshipRequest;
import Helper.ConnectionProvider;

@WebServlet("/RequestMentorship")
public class RequestMentorshipServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public RequestMentorshipServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String student_username = request.getParameter("student_username");
		String alumni_username = request.getParameter("alumni_username");
		String message = request.getParameter("message");
		
		String status = "pending";

		MentorshipRequest mentorshipRequest = new MentorshipRequest(student_username, alumni_username, message, status, null);

		MentorshipDao mentorshipDao = new MentorshipDao(ConnectionProvider.getConnection());
		boolean success = mentorshipDao.addRequest(mentorshipRequest);

		if (success) {
			response.sendRedirect("StudentHome.jsp?status=success");
		} else {
			response.sendRedirect("StudentHome.jsp?status=fail");
		}
	}

}