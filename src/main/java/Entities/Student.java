package Entities;

public class Student {
	private String student_name;
	private String student_email;
	private String student_mobile;
	private String student_department;
	private int student_graduation_year;
	private int student_password;
	private String student_username;
	public Student() {
		super();
	}
	public String getStudent_name() {
		return student_name;
	}
	public void setStudent_name(String student_name) {
		this.student_name = student_name;
	}
	public String getStudent_email() {
		return student_email;
	}
	public void setStudent_email(String student_email) {
		this.student_email = student_email;
	}
	public String getStudent_mobile() {
		return student_mobile;
	}
	public void setStudent_mobile(String student_mobile) {
		this.student_mobile = student_mobile;
	}
	public String getStudent_department() {
		return student_department;
	}
	public void setStudent_department(String student_department) {
		this.student_department = student_department;
	}
	public int getStudent_graduation_year() {
		return student_graduation_year;
	}
	public void setStudent_graduation_year(int student_graduation_year) {
		this.student_graduation_year = student_graduation_year;
	}
	public int getStudent_password() {
		return student_password;
	}
	public void setStudent_password(int student_password) {
		this.student_password = student_password;
	}
	public String getStudent_username() {
		return student_username;
	}
	public void setStudent_username(String student_username) {
		this.student_username = student_username;
	}
	
	public Student(String student_name, String student_email, String student_mobile, String student_department,
			int student_graduation_year, int student_password, String student_username) {
		super();
		this.student_name = student_name;
		this.student_email = student_email;
		this.student_mobile = student_mobile;
		this.student_department = student_department;
		this.student_graduation_year = student_graduation_year;
		this.student_password = student_password;
		this.student_username = student_username;
	}
}
