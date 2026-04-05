package org.hostel.repository;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.mysql.cj.xdevapi.Result;

public class DBconfig {
protected Connection conn;
protected Result rs;
protected PreparedStatement stmt;
public DBconfig() {
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn=DriverManager.getConnection("jdbc:mysql://localhost:3307/hostelmanagement","root","root");
	}catch(Exception e) {
		System.out.print("error"+e);
	}
}
}
