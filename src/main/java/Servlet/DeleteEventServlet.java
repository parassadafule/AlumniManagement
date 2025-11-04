package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.EventDao;
import Helper.ConnectionProvider;

@WebServlet("/DeleteEvent")
public class DeleteEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteEventServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		int event_id = Integer.parseInt(request.getParameter("event_id"));

		EventDao eventDao = new EventDao(ConnectionProvider.getConnection());
		boolean success = eventDao.deleteEvent(event_id);

		if (success) {
			response.sendRedirect("Events.jsp?status=delete_success");
		} else {
			response.sendRedirect("Events.jsp?status=delete_fail");
		}
	}

}