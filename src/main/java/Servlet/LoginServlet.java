package Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;

import DAO.AlumniDao;
import DAO.MentorDao;
import DAO.StudentDao;
import DAO.UserDao;
import DAO.StoriesDao;
import Entities.Users;
import Entities.Alumni;
import Entities.MentorProgram;
import Entities.Stories;
import Entities.Student;
import Helper.ConnectionProvider;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		
		// Prevent caching to avoid back button issues
		response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		response.setHeader("Pragma", "no-cache");
		response.setDateHeader("Expires", 0);
		
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		
		UserDao dao = new UserDao(ConnectionProvider.getConnection());
		StudentDao dao2 = new StudentDao(ConnectionProvider.getConnection());
		AlumniDao dao3 = new AlumniDao(ConnectionProvider.getConnection());
		StoriesDao dao4 = new StoriesDao(ConnectionProvider.getConnection());
		MentorDao dao5 = new MentorDao(ConnectionProvider.getConnection());
		
		Users user = dao.getUsernameAndPassword(username, password);
		Student student = dao2.getUserData(username);
		Alumni alumni = dao3.getAlumniData(username);
		Stories story = dao4.getStory(username);
		ArrayList<Stories> stories = dao4.getAllCategories();
		ArrayList<MentorProgram> program = dao5.getAllPrograms();
		
		if(user==null) {
			response.sendRedirect("Login.jsp");
		}else {
			HttpSession s = request.getSession();
			s.setAttribute("currentUser", user);
			s.setAttribute("currentStudent", student);
			s.setAttribute("currentAlumni", alumni);
			s.setAttribute("alumniStory", story);
			s.setAttribute("alumniStories", stories);
			s.setAttribute("mentorshipProgram", program);
			if(user.getUser_type().equals("student")) {
				response.sendRedirect("StudentHome.jsp");
			}else {
				response.sendRedirect("AlumniHome.jsp");
			}
		}
	}

}
