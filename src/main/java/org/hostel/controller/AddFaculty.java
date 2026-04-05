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
import org.hostel.model.faculty;
import org.hostel.repository.FacultyRepository;


import com.fasterxml.jackson.databind.ObjectMapper;

@WebServlet("/addfaculty")
public class AddFaculty extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AddFaculty() {
        super();
        // TODO Auto-generated constructor stub
    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		faculty faculty = new faculty();
		faculty.setName(name);
		faculty.setEmail(email);
		faculty.setPassword(password);
		FacultyRepository facultyDao = new FacultyRepository();
	    facultyDao.addFaculty(faculty);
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
