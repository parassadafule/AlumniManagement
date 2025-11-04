package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.EventDao;
import Entities.Event;
import Helper.ConnectionProvider;

@WebServlet("/CreateEvent")
public class CreateEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public CreateEventServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String event_date = request.getParameter("event_date");
		String location = request.getParameter("location");
		String organizer_username = request.getParameter("organizer_username");

		Event event = new Event(title, description, event_date, location, organizer_username);

		EventDao eventDao = new EventDao(ConnectionProvider.getConnection());
		boolean success = eventDao.addEvent(event);

		if (success) {
			response.sendRedirect("Events.jsp?status=success");
		} else {
			response.sendRedirect("Events.jsp?status=fail");
		}
	}

}