package Entities;

public class MentorshipRequest {
	private int request_id;
	private String student_username;
	private String alumni_username;
	private String message;
	private String status;
	private String requested_date;

	public MentorshipRequest() {
		super();
	}

	public MentorshipRequest(int request_id, String student_username, String alumni_username, String message,
			String status, String requested_date) {
		super();
		this.request_id = request_id;
		this.student_username = student_username;
		this.alumni_username = alumni_username;
		this.message = message;
		this.status = status;
		this.requested_date = requested_date;
	}

	public MentorshipRequest(String student_username, String alumni_username, String message, String status,
			String requested_date) {
		super();
		this.student_username = student_username;
		this.alumni_username = alumni_username;
		this.message = message;
		this.status = status;
		this.requested_date = requested_date;
	}

	public int getRequest_id() {
		return request_id;
	}

	public void setRequest_id(int request_id) {
		this.request_id = request_id;
	}

	public String getStudent_username() {
		return student_username;
	}

	public void setStudent_username(String student_username) {
		this.student_username = student_username;
	}

	public String getAlumni_username() {
		return alumni_username;
	}

	public void setAlumni_username(String alumni_username) {
		this.alumni_username = alumni_username;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getRequested_date() {
		return requested_date;
	}

	public void setRequested_date(String requested_date) {
		this.requested_date = requested_date;
	}
}