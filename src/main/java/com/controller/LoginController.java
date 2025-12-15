package com.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import com.entity.Admin;
import com.entity.Student;
import com.model.LoginRequest;
import com.service.AdminService;
import com.service.StudentService;

@Controller
public class LoginController {
	
	@Autowired
	BCryptPasswordEncoder passwordEncoder;
	
	@Autowired
	AdminService adminService;
	
	@Autowired
	StudentService studentService;
	
	@RequestMapping(path = "/login")
    public String getLoginPage() {
	return "login/login";
   }
	
	@RequestMapping(path="/loginCheck")
    public String getWelcomePage(@ModelAttribute LoginRequest loginRequest, Model model , HttpSession session) {
		Student student = studentService.getStudentByEmail(loginRequest.getEmail());
	 if(student != null) {
		 session.setAttribute("studentSession", student);
		System.out.println("Password : "+student.getPassword());
		System.out.println("Entered Password : "+loginRequest.getPassword());
		boolean match = passwordEncoder.matches(loginRequest.getPassword(), student.getPassword());
		System.out.println("Boolean Value : "+match);
		  if(match) {
		  return "student/studentDashboard";
		 }
	}else {
		Admin admin = adminService.getAdminByEmailAndPassword(loginRequest.getEmail(), loginRequest.getPassword());
		  if(admin!=null) {
		 session.setAttribute("adminSession", admin);
		 return "admin/adminDashboard";	
		}
	}
	  return "redirect:/login";
	 
 }
}
