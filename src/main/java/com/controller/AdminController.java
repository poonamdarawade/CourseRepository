package com.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.entity.Admin;
import com.entity.Course;
import com.entity.Enrollment;
import com.entity.Student;
import com.service.CourseService;
import com.service.StudentService;

@Controller
@RequestMapping("/admin")
public class AdminController {
	
	@Autowired
	CourseService courseService;
	
	@Autowired
	StudentService studentService;
	
	@RequestMapping(path="/")
	public String getIndexPage() {
		return "index";
	}

	// get adminDashboard page
	@RequestMapping(path="/dashboard")
	public String getAdminDashboard() {
		return "admin/adminDashboard";	
	}
	
	//  Admin View All Courses
	@RequestMapping(path="/manageCourses")
	public String manageCourses(Model model) {
		List<Course> listOfCourses = this.courseService.getAllCourses();
		model.addAttribute("courseList", listOfCourses);
		return "admin/manageCourses";		
	}
	
	/********************Get addNewCourse.jsp Page*********************************************************/
	// get addNewCourse.jsp page
	@RequestMapping(path = "/addCourse")
	public String getAddCourseForm() {
		return "admin/addNewCourse";		
	}
	
	/*********************Save Course ********************************************************/
	// save new course and redirect this to manageCourses page where view all courses
	@RequestMapping(path ="/saveCourse")
	public String saveCourse(@ModelAttribute Course course, Model model) {
		this.courseService.saveCourse(course);
		List<Course> listOfCourses = this.courseService.getAllCourses();
		model.addAttribute("courseList", listOfCourses);
		return "admin/manageCourses";	
	}
	
	/*************************view Course By Id*****************************************************************/
	// view specific course which id pass in <a href="<%=contextPath %>/admin/viewCourse/<%= c.getId() %>"
	//class="btn-view">View</a>  
	@RequestMapping(path="/viewCourse/{courseId}")
	public String viewCourse(@PathVariable("courseId") int courseId, Model model) {
		Course courseById = courseService.getCourseById(courseId);	
		model.addAttribute("course", courseById);
		return "admin/viewCourse";		
	}
	
	/*********************get updateCourse.jsp Page*****************************************************************/
	// get updateCourse.jsp page with already exist course data 
	// <a href="<%=contextPath %>/admin/updateCourse/<%= c.getId() %>"class="btn-view">Update</a>
	@RequestMapping(path="/updateCourse/{courseId}")
	public String updateCourse(@PathVariable("courseId") int courseId, Model model) {
		Course courseById = courseService.getCourseById(courseId);	
		model.addAttribute("course", courseById);
		return "admin/updateCourse";
	}
	
	/************************update course and redirect to manageCourses page******************************/
	
	//update course data and redirect to manageCourses page
	// from manageCourses page and view page also we can update 
	//<form action="<%= contextPath %>/admin/updateCourseData" method="post">
	@RequestMapping(path="/updateCourseData")
	public String updateCourseData(@ModelAttribute Course course, Model model) {
		courseService.updateCourseData(course);
		List<Course> listOfCourses = this.courseService.getAllCourses();
		model.addAttribute("courseList", listOfCourses);
		return "admin/manageCourses";	
	}
	
	
	/***************************delete course**************************************************/ 
	// from manageCourses page and view page also we can update 
    /*<a href="<%=contextPath %>/admin/deleteCourse/<%= c.getId() %>"class="btn-delete"
      onclick="return confirm('Are you sure you want to delete this course?');"> Delete*/
	@RequestMapping("/deleteCourse/{courseId}")
	public String deleteCourse(@PathVariable("courseId") int courseId, Model model) {
        Course course = courseService.getCourseById(courseId);
	    if (course != null) {
	        courseService.deleteCourse(course);
	    }
        List<Course> listOfCourses = courseService.getAllCourses();
	    model.addAttribute("courseList", listOfCourses);
	    return "admin/manageCourses";
	}

	/****************Get All Students********************************************************************/
	// get All Students
	@RequestMapping(path="/allStudents")
	public String getAllStudents(Model model, HttpSession session) {
				
		List<Student>listOfStudent = this.studentService.getAllStudents();
		model.addAttribute("studentList", listOfStudent);
		
		Map<Integer, List<Integer>>studentCourseMap = new HashMap<Integer, List<Integer>>();
		for(Student s : listOfStudent) {
			List<Integer> courseIds  = this.studentService.getEnrollmentByStudentId(s.getId())
			.stream()
            .map(Enrollment::getCourseId)
            .collect(Collectors.toList());
			studentCourseMap.put(s.getId(), courseIds);
		}
		
		model.addAttribute("studentCourseMap", studentCourseMap);
		return "admin/allStudents";
	}
	
	/*************************View Admin Profile*********************************************************/
	//admin profile
	@RequestMapping(path="/myProfile")
	public String getAdminProfilePage(Model model, HttpSession session) {
		Admin admin = (Admin) session.getAttribute("adminSession");
		model.addAttribute("adminSession", admin);
		return "admin/myProfile";		
	}
	
	/**************************get Loging Page after click on logOut ******************************/
	// logout
	@RequestMapping("/logout")
	public String logout(HttpSession session) {
	    session.invalidate();     // Destroy session completely
	    return "redirect:/login";   // Redirect to login page
	}
	
}
