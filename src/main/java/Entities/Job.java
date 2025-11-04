package Entities;

public class Job {
	private int job_id;
	private String job_title;
	private String job_company;
	private String job_description;
	private String job_location;
	private String job_posted_by;
	private String job_posted_date;
	private String job_apply_link;

	public Job() {
		super();
	}

	public Job(int job_id, String job_title, String job_company, String job_description, String job_location,
			String job_posted_by, String job_posted_date, String job_apply_link) {
		super();
		this.job_id = job_id;
		this.job_title = job_title;
		this.job_company = job_company;
		this.job_description = job_description;
		this.job_location = job_location;
		this.job_posted_by = job_posted_by;
		this.job_posted_date = job_posted_date;
		this.job_apply_link = job_apply_link;
	}

	public Job(String job_title, String job_company, String job_description, String job_location, String job_posted_by,
			String job_posted_date, String job_apply_link) {
		super();
		this.job_title = job_title;
		this.job_company = job_company;
		this.job_description = job_description;
		this.job_location = job_location;
		this.job_posted_by = job_posted_by;
		this.job_posted_date = job_posted_date;
		this.job_apply_link = job_apply_link;
	}

	public int getJob_id() {
		return job_id;
	}

	public void setJob_id(int job_id) {
		this.job_id = job_id;
	}

	public String getTitle() {
		return job_title;
	}

	public void setTitle(String job_title) {
		this.job_title = job_title;
	}

	public String getCompany() {
		return job_company;
	}

	public void setCompany(String job_company) {
		this.job_company = job_company;
	}

	public String getDescription() {
		return job_description;
	}

	public void setDescription(String job_description) {
		this.job_description = job_description;
	}

	public String getLocation() {
		return job_location;
	}

	public void setLocation(String job_location) {
		this.job_location = job_location;
	}

	public String getPosted_by_username() {
		return job_posted_by;
	}

	public void setPosted_by_username(String job_posted_by) {
		this.job_posted_by = job_posted_by;
	}

	public String getPosted_date() {
		return job_posted_date;
	}

	public void setPosted_date(String job_posted_date) {
		this.job_posted_date = job_posted_date;
	}

	public String getJob_apply_link() {
		return job_apply_link;
	}

	public void setJob_apply_link(String job_apply_link) {
		this.job_apply_link = job_apply_link;
	}
}