package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import Entities.Job;

public class JobDao {
	private Connection con;

	public JobDao(Connection con) {
		super();
		this.con = con;
	}

	public ArrayList<Job> getAllJobs() {
		ArrayList<Job> list = new ArrayList<>();

		try {
			String q = "select * from jobs order by job_posted_date desc";
			Statement st = this.con.createStatement();
			ResultSet set = st.executeQuery(q);
			while (set.next()) {
				int job_id = set.getInt("job_id");
				String job_title = set.getString("job_title");
				String job_company = set.getString("job_company");
				String job_description = set.getString("job_description");
				String job_location = set.getString("job_location");
				String job_posted_by = set.getString("job_posted_by");
				String job_posted_date = set.getString("job_posted_date");
				String job_apply_link = set.getString("job_apply_link");
				Job job = new Job(job_id, job_title, job_company, job_description, job_location, job_posted_by,
						job_posted_date, job_apply_link);
				list.add(job);

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean addJob(Job job) {
		boolean added = false;
		try {
			String query = "INSERT INTO jobs(job_title, job_company, job_description, job_location, job_posted_by, job_posted_date, job_apply_link) VALUES (?, ?, ?, ?, ?, ?, ?)";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, job.getTitle());
			pstmt.setString(2, job.getCompany());
			pstmt.setString(3, job.getDescription());
			pstmt.setString(4, job.getLocation());
			pstmt.setString(5, job.getPosted_by_username());
			pstmt.setString(6, job.getPosted_date());
			pstmt.setString(7, job.getJob_apply_link());

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				added = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return added;
	}

	public boolean updateJob(int job_id, String title, String company, String description, String location, String apply_link) {
		boolean updated = false;
		try {
			String query = "UPDATE jobs SET job_title = ?, job_company = ?, job_description = ?, job_location = ?, job_apply_link = ? WHERE job_id = ?";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, title);
			pstmt.setString(2, company);
			pstmt.setString(3, description);
			pstmt.setString(4, location);
			pstmt.setString(5, apply_link);
			pstmt.setInt(6, job_id);

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				updated = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return updated;
	}

	public boolean deleteJob(int job_id) {
		boolean deleted = false;
		try {
			String query = "DELETE FROM jobs WHERE job_id = ?";
			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setInt(1, job_id);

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