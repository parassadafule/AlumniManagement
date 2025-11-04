package Entities;

public class MentorProgram {
	private String mentor_name;
	private String program_name;
	private String program_type;
	private String program_location;
	public MentorProgram(String mentor_name, String program_name, String program_type, String program_location) {
		super();
		this.mentor_name = mentor_name;
		this.program_name = program_name;
		this.program_type = program_type;
		this.program_location = program_location;
	}
	public String getMentor_name() {
		return mentor_name;
	}
	public void setMentor_name(String mentor_name) {
		this.mentor_name = mentor_name;
	}
	public String getProgram_name() {
		return program_name;
	}
	public void setProgram_name(String program_name) {
		this.program_name = program_name;
	}
	public String getProgram_type() {
		return program_type;
	}
	public void setProgram_type(String program_type) {
		this.program_type = program_type;
	}
	public String getProgram_location() {
		return program_location;
	}
	public void setProgram_location(String program_location) {
		this.program_location = program_location;
	}
	public MentorProgram() {
		super();
	}
	
}
