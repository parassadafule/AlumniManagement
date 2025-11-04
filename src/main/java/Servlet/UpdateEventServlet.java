package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.EventDao;
import Helper.ConnectionProvider;

@WebServlet("/UpdateEvent")
public class UpdateEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateEventServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int event_id = Integer.parseInt(request.getParameter("event_id"));
		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String event_date = request.getParameter("event_date");
		String location = request.getParameter("location");

		EventDao eventDao = new EventDao(ConnectionProvider.getConnection());
		boolean success = eventDao.updateEvent(event_id, title, description, event_date, location);

		if (success) {
			response.sendRedirect("Events.jsp?status=update_success");
		} else {
			response.sendRedirect("Events.jsp?status=update_fail");
		}
	}

}