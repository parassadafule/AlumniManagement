package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;

import Entities.MentorshipRequest;

public class MentorshipDao {
	private Connection con;

	public MentorshipDao(Connection con) {
		super();
		this.con = con;
	}

	public ArrayList<MentorshipRequest> getRequestsForAlumni(String alumni_username) {
		ArrayList<MentorshipRequest> list = new ArrayList<>();

		try {
			String q = "select * from mentorship_requests where alumni_username = ? order by requested_date desc";
			PreparedStatement pstmt = con.prepareStatement(q);
			pstmt.setString(1, alumni_username);
			ResultSet set = pstmt.executeQuery();
			while (set.next()) {
				int request_id = set.getInt("request_id");
				String student_username = set.getString("student_username");
				String alumni_username_db = set.getString("alumni_username");
				String message = set.getString("message");
				String status = set.getString("status");
				String requested_date = set.getString("requested_date");
				MentorshipRequest request = new MentorshipRequest(request_id, student_username, alumni_username_db,
						message, status, requested_date);
				list.add(request);

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean addRequest(MentorshipRequest request) {
		boolean added = false;
		try {
			LocalDate currentDate = LocalDate.now();
			String query = "INSERT INTO mentorship_requests(student_username, alumni_username, message, status, requested_date) VALUES (?, ?, ?, ?, ?)";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, request.getStudent_username());
			pstmt.setString(2, request.getAlumni_username());
			pstmt.setString(3, request.getMessage());
			pstmt.setString(4, request.getStatus());
			pstmt.setDate(5, java.sql.Date.valueOf(currentDate));

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				added = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return added;
	}

	public ArrayList<MentorshipRequest> getRequestsForStudent(String student_username) {
		ArrayList<MentorshipRequest> list = new ArrayList<>();

		try {
			String q = "select * from mentorship_requests where student_username = ? order by requested_date desc";
			PreparedStatement pstmt = con.prepareStatement(q);
			pstmt.setString(1, student_username);
			ResultSet set = pstmt.executeQuery();
			while (set.next()) {
				int request_id = set.getInt("request_id");
				String student_username_db = set.getString("student_username");
				String alumni_username = set.getString("alumni_username");
				String message = set.getString("message");
				String status = set.getString("status");
				String requested_date = set.getString("requested_date");
				MentorshipRequest request = new MentorshipRequest(request_id, student_username_db, alumni_username,
						message, status, requested_date);
				list.add(request);

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean updateRequestStatus(int request_id, String status) {
		boolean updated = false;
		try {
			String query = "UPDATE mentorship_requests SET status = ? WHERE request_id = ?";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, status);
			pstmt.setInt(2, request_id);

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				updated = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return updated;
	}
}