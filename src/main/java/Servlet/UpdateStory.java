package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import DAO.StoriesDao;
import Entities.Stories;
import Helper.ConnectionProvider;


@WebServlet("/UpdateStory")
public class UpdateStory extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public UpdateStory() {
        super();
    }
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
        String newStory = request.getParameter("story");

        StoriesDao storiesDao = new StoriesDao(ConnectionProvider.getConnection());
        boolean updateStatus = storiesDao.updateStory(username, newStory);

        Stories updatedStory = storiesDao.getStory(username);

        if (updateStatus && updatedStory != null) {
        	response.sendRedirect("AlumniHome.jsp?status=success");
        } else {
        	response.sendRedirect("AlumniHome.jsp?status=fail");
        }

        request.getRequestDispatcher("AlumniHome.jsp").forward(request, response);
    }

}
