package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.MentorDao;
import Entities.MentorProgram;
import Helper.ConnectionProvider;

@WebServlet("/PostMentorshipProgram")
public class PostMentorshipProgramServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public PostMentorshipProgramServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String program_name = request.getParameter("program_name");
		String description = request.getParameter("description");
		String mentor_name = request.getParameter("mentor_name");

		MentorProgram program = new MentorProgram(mentor_name, program_name, description, "Online");

		MentorDao mentorDao = new MentorDao(ConnectionProvider.getConnection());
		boolean success = mentorDao.addProgram(program);

		if (success) {
			response.sendRedirect("Mentorship.jsp?status=program_success");
		} else {
			response.sendRedirect("Mentorship.jsp?status=program_fail");
		}
	}
}