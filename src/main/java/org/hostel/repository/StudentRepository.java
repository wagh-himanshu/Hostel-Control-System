package org.hostel.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.hostel.model.Student;

public class StudentRepository extends DBconfig{
	protected Connection conn;
	  protected ResultSet rs;
	  protected PreparedStatement ps;
	  public StudentRepository(){
		  super();
		  conn=super.conn;
	  }
		  public boolean addStudent(Student student) {
			  boolean isStudentAdded = false;
			  try (
			           PreparedStatement stmt = conn.prepareStatement("INSERT INTO student VALUES ('0',?,?,?,?,?,?,?,?,?,?,?)")) 
			           {
			            stmt.setString(1, student.getName());
			            stmt.setString(2, student.getMobile_no());
			            stmt.setString(3, student.getDob());
			            stmt.setString(4, student.getEmail());
			            stmt.setString(5, student.getAddress());
			            stmt.setString(6, student.getAadhar_card());
			            stmt.setString(7, student.getGender());
			            stmt.setString(8, student.getCaste());
			            stmt.setString(9, student.getMarksheet());
			            stmt.setString(10, student.getPassport());
			            stmt.setString(11, student.getPassword());
			            stmt.executeUpdate();
			        } catch (Exception e) {
			            e.printStackTrace();
			            System.out.println("error"+e);
			        }
			  return isStudentAdded;
	  }
}
