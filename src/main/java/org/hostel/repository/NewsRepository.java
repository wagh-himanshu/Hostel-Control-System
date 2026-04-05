package org.hostel.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.hostel.model.News;


public class NewsRepository extends DBconfig {
	protected Connection conn;
	  protected ResultSet rs;
	  protected PreparedStatement ps;
	  public NewsRepository(){
		  super();
		  conn=super.conn;
	  }
	  
	  public void addNews(News news) {
		  try (
		           PreparedStatement stmt = conn.prepareStatement("INSERT INTO news VALUES ('0',?, ?)")) 
		           {
		            stmt.setString(1, news.getTitle());
		            stmt.setString(2, news.getDescription());
		            stmt.executeUpdate();
		        } catch (Exception e) {
		            e.printStackTrace();
		            System.out.println("error"+e);
		        }
     }
}
