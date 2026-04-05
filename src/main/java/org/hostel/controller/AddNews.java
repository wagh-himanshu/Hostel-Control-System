package org.hostel.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hostel.model.News;
import org.hostel.repository.NewsRepository;

import com.fasterxml.jackson.databind.ObjectMapper;


@WebServlet("/addnews")
public class AddNews extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
    public AddNews() {
        super();
        // TODO Auto-generated constructor stub
    }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		String title=request.getParameter("title");
		String description=request.getParameter("description");
		News newss = new News();
		newss.setTitle(title);
		newss.setDescription(description);
		NewsRepository news = new NewsRepository();
	    news.addNews(newss);
	    Map<String,Object> successResponse = new HashMap<>();
        successResponse.put("status_code", 200);
        successResponse.put("data", null);
        successResponse.put("message", "Admin added successfully!");
        ObjectMapper objectMapper = new ObjectMapper();
        String successJson = objectMapper.writeValueAsString(successResponse);
        response.setContentType("application/json");
        out.print(successJson);
	}

}
