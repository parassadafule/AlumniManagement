package Entities;

public class Event {
	private int event_id;
	private String event_title;
	private String event_description;
	private String event_date;
	private String event_location;
	private String event_organizer;

	public Event() {
		super();
	}

	public Event(int event_id, String event_title, String event_description, String event_date, String event_location,
			String event_organizer) {
		super();
		this.event_id = event_id;
		this.event_title = event_title;
		this.event_description = event_description;
		this.event_date = event_date;
		this.event_location = event_location;
		this.event_organizer = event_organizer;
	}

	public Event(String event_title, String event_description, String event_date, String event_location,
			String event_organizer) {
		super();
		this.event_title = event_title;
		this.event_description = event_description;
		this.event_date = event_date;
		this.event_location = event_location;
		this.event_organizer = event_organizer;
	}

	public int getEvent_id() {
		return event_id;
	}

	public void setEvent_id(int event_id) {
		this.event_id = event_id;
	}

	public String getTitle() {
		return event_title;
	}

	public void setTitle(String event_title) {
		this.event_title = event_title;
	}

	public String getDescription() {
		return event_description;
	}

	public void setDescription(String event_description) {
		this.event_description = event_description;
	}

	public String getEvent_date() {
		return event_date;
	}

	public void setEvent_date(String event_date) {
		this.event_date = event_date;
	}

	public String getLocation() {
		return event_location;
	}

	public void setLocation(String event_location) {
		this.event_location = event_location;
	}

	public String getOrganizer_username() {
		return event_organizer;
	}

	public void setOrganizer_username(String event_organizer) {
		this.event_organizer = event_organizer;
	}
}