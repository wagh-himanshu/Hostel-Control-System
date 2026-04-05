package org.hostel.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.hostel.model.faculty;

public class FacultyRepository extends DBconfig {
	protected Connection conn;
	  protected ResultSet rs;
	  protected PreparedStatement ps;
	  public FacultyRepository(){
		  super();
		  conn=super.conn;
	  }
	  
		  public void addFaculty(faculty faculty) {
			  try (
			           PreparedStatement stmt = conn.prepareStatement("INSERT INTO faculty VALUES ('0',?, ?,?)")) 
			           {
			            stmt.setString(1, faculty.getName());
			            stmt.setString(2, faculty.getEmail());
			            stmt.setString(3, faculty.getPassword());
			            stmt.executeUpdate();
			        } catch (Exception e) {
			            e.printStackTrace();
			            System.out.println("error"+e);
			        }
	  }
}
