package Entities;

public class Alumni {
	private String alumni_name;
	private String alumni_email;
	private String alumni_mobile;
	private String alumni_department;
	private int alumni_graduated_year;
	private int alumni_password;
	public Alumni() {
		super();
	}
	public String getAlumni_name() {
		return alumni_name;
	}
	public void setAlumni_name(String alumni_name) {
		this.alumni_name = alumni_name;
	}
	public String getAlumni_email() {
		return alumni_email;
	}
	public void setAlumni_email(String alumni_email) {
		this.alumni_email = alumni_email;
	}
	public String getAlumni_mobile() {
		return alumni_mobile;
	}
	public void setAlumni_mobile(String alumni_mobile) {
		this.alumni_mobile = alumni_mobile;
	}
	public String getAlumni_department() {
		return alumni_department;
	}
	public void setAlumni_department(String alumni_department) {
		this.alumni_department = alumni_department;
	}
	public int getAlumni_graduated_year() {
		return alumni_graduated_year;
	}
	public void setAlumni_graduated_year(int alumni_graduated_year) {
		this.alumni_graduated_year = alumni_graduated_year;
	}
	public int getAlumni_password() {
		return alumni_password;
	}
	public void setAlumni_password(int alumni_password) {
		this.alumni_password = alumni_password;
	}
	public String getAlumni_username() {
		return alumni_username;
	}
	public void setAlumni_username(String alumni_username) {
		this.alumni_username = alumni_username;
	}
	public Alumni(String alumni_name, String alumni_email, String alumni_mobile, String alumni_department,
			int alumni_graduated_year, int alumni_password, String alumni_username) {
		super();
		this.alumni_name = alumni_name;
		this.alumni_email = alumni_email;
		this.alumni_mobile = alumni_mobile;
		this.alumni_department = alumni_department;
		this.alumni_graduated_year = alumni_graduated_year;
		this.alumni_password = alumni_password;
		this.alumni_username = alumni_username;
	}
	private String alumni_username;
}
