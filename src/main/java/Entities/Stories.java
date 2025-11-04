package Entities;

public class Stories {
	private String alumni_name;
	private String alumni_username;
	public Stories() {
		super();
	}
	public Stories(String alumni_name, String alumni_username, String alumni_story) {
		super();
		this.alumni_name = alumni_name;
		this.alumni_username = alumni_username;
		this.alumni_story = alumni_story;
	}
	private String alumni_story;
	public String getAlumni_name() {
		return alumni_name;
	}
	public void setAlumni_name(String alumni_name) {
		this.alumni_name = alumni_name;
	}
	public String getAlumni_username() {
		return alumni_username;
	}
	public void setAlumni_username(String alumni_username) {
		this.alumni_username = alumni_username;
	}
	public String getAlumni_story() {
		return alumni_story;
	}
	public void setAlumni_story(String alumni_story) {
		this.alumni_story = alumni_story;
	}
	
	
}
