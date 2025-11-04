package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import Entities.Event;

public class EventDao {
	private Connection con;

	public EventDao(Connection con) {
		super();
		this.con = con;
	}

	public ArrayList<Event> getAllEvents() {
		ArrayList<Event> list = new ArrayList<>();

		try {
			String q = "select * from events order by event_date desc";
			Statement st = this.con.createStatement();
			ResultSet set = st.executeQuery(q);
			while (set.next()) {
				int event_id = set.getInt("event_id");
				String event_title = set.getString("event_title");
				String event_description = set.getString("event_description");
				String event_date = set.getString("event_date");
				String event_location = set.getString("event_location");
				String event_organizer = set.getString("event_organizer");
				Event event = new Event(event_id, event_title, event_description, event_date, event_location,
						event_organizer);
				list.add(event);

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean addEvent(Event event) {
		boolean added = false;
		try {
			String query = "INSERT INTO events(event_title, event_description, event_date, event_location, event_organizer) VALUES (?, ?, ?, ?, ?)";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, event.getTitle());
			pstmt.setString(2, event.getDescription());
			pstmt.setString(3, event.getEvent_date());
			pstmt.setString(4, event.getLocation());
			pstmt.setString(5, event.getOrganizer_username());

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				added = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return added;
	}

	public boolean updateEvent(int event_id, String title, String description, String event_date, String location) {
		boolean updated = false;
		try {
			String query = "UPDATE events SET event_title = ?, event_description = ?, event_date = ?, event_location = ? WHERE event_id = ?";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, title);
			pstmt.setString(2, description);
			pstmt.setString(3, event_date);
			pstmt.setString(4, location);
			pstmt.setInt(5, event_id);

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				updated = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return updated;
	}

	public boolean deleteEvent(int event_id) {
		boolean deleted = false;
		try {
			String query = "DELETE FROM events WHERE event_id = ?";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setInt(1, event_id);

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				deleted = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return deleted;
	}
}