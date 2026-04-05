package org.hostel.controller;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import org.hostel.model.Student;
import org.hostel.repository.StudentRepository;

import com.fasterxml.jackson.databind.ObjectMapper;


@WebServlet("/addstudent")
public class AddStudent extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AddStudent() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		String name=request.getParameter("name");
		String mobile_no=request.getParameter("mobile_no");
		String dob=request.getParameter("dob");
		String email=request.getParameter("email");
		String address=request.getParameter("address");
		String aadharcard=request.getParameter("aadhar_card");
		String gender=request.getParameter("gender");
		String caste=request.getParameter("caste");
		String marksheet=request.getParameter("marksheet");
		String passport=request.getParameter("passport");
		String password=request.getParameter("password");
//		  Date currentDate = new Date();
//		  SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
//	      String datetime = dateFormat.format(currentDate);
		 
		 
//	        Part filePartt = request.getPart("marksheet");
//	        Part filePart = request.getPart("passport");
//	        
//	        String fileNameLogo = (filePartt != null && filePartt.getSize() > 0) ? getFileName(filePartt) : null;
//	        String fileName = (filePart != null && filePart.getSize() > 0) ? getFileName(filePart) : null;
//	        String marksheet=null;
//	        String passport=null;
//	        
//	        if ((fileNameLogo != null && !fileNameLogo.isEmpty()) || (fileName != null && !fileName.isEmpty())) {
//	             marksheet = (fileNameLogo != null) ? saveFile(filePartt, fileNameLogo) : null;
//	             passport = (fileName != null) ? saveFile(filePart, fileName) : null;
//	        }
	    
	    Student student = new Student();
	     student.setName(name);
	     student.setMobile_no(mobile_no);	
	     student.setDob(dob);
	     student.setEmail(email);
	     student.setAddress(address);
	     student.setAadhar_card(aadharcard);
	     student.setGender(gender);	
	     student.setCaste(caste);
	     student.setMarksheet(marksheet);
	     student.setPassport(passport);
	     student.setPassword(password);
		StudentRepository studentDao = new StudentRepository();
		 boolean isServiceProviderAdded = studentDao.addStudent(student);
	        if (isServiceProviderAdded) {
	            request.setAttribute("successMessage", "Service product added successfully.");
	        } else {
	            request.setAttribute("errorMessage", "Failed to add service product.");
	        }
//		 request.setAttribute("sutudent", student);
//	        RequestDispatcher dispatcher = request.getRequestDispatcher("");
//	        dispatcher.forward(request, response);
	        Map<String,Object> successResponse = new HashMap<>();
	        successResponse.put("status_code", 200);
	        successResponse.put("data", null);
	        successResponse.put("message", "Admin added successfully!");
	        ObjectMapper objectMapper = new ObjectMapper();
	        String successJson = objectMapper.writeValueAsString(successResponse);
	        response.setContentType("application/json");
	        out.print(successJson);
	}


	private String getFileName(Part part) {
	    String contentDisposition = part.getHeader("content-disposition");
	    String[] tokens = contentDisposition.split(";");
	    for (String token : tokens) {
	        if (token.trim().startsWith("filename")) {
	            return token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
	        }
	    }
	    return "";
	}

	private String saveFile(Part part, String fileName) throws IOException {
	    String uploadDirectory = "C:\\Users\\shrey\\eclipse-workspace\\Service_folio\\src\\main\\webapp\\assets\\upload"; // Change this to your desired directory
	    String filePath =  fileName;
	    
	    try (InputStream input = part.getInputStream();
	         FileOutputStream output = new FileOutputStream(filePath)) {
	        byte[] buffer = new byte[1024];
	        int bytesRead;
	        while ((bytesRead = input.read(buffer)) != -1) {
	            output.write(buffer, 0, bytesRead);
	        }
	    }
	    return filePath;
	}
}