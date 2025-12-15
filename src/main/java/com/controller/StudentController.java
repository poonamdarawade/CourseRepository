package com.controller;

import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.entity.Course;
import com.entity.Enrollment;
import com.entity.Student;
import com.repository.CourseRepository;
import com.service.CourseService;
import com.service.StudentService;
import com.razorpay.Order;
import com.razorpay.RazorpayClient;
import org.json.JSONObject;

@Controller
@RequestMapping("/student")
public class StudentController {

    private final CourseService courseService;

    @Autowired
    BCryptPasswordEncoder passwordEncoder;

    @Autowired 
    StudentService studentService;

    @Autowired
    CourseRepository courseRepository;

    // Razorpay Keys
    private final String KEY = "rzp_test_123456789";  
    private final String SECRET = "your_secret_key_here";  

    StudentController(CourseService courseService) {
        this.courseService = courseService;
    }

    @RequestMapping("/register")
    public String getRegisterPage() {
        return "/student/register";
    }

    @RequestMapping("/registerStudent")
    public String registerStudent(@ModelAttribute("Student") Student student, Model model) {
        boolean isExist = studentService.isEmailExist(student.getEmail());

        if (isExist) {
            model.addAttribute("msg", "Email Already Exist");
            return "student/register";
        }

        student.setPassword(passwordEncoder.encode(student.getPassword()));
        studentService.registerStudent(student);
        return "redirect:/login";
    }

    @RequestMapping("/dashboard")
    public String getstudentDashboard() {
        return "student/studentDashboard";
    }

    
    //<a href="<%=contextPath %>/student/availableCourses">Available Courses</a>
    @RequestMapping("/availableCourses")
    public String viewAllCourses(Model model, HttpSession session) {

        Student student = (Student) session.getAttribute("studentSession");
        int studentId = student.getId();

        List<Course> listOfCourses = this.courseRepository.getAllCourses();
        model.addAttribute("courseList", listOfCourses);

//use  here to replace "enroll" button with "re-enroll" if student allready enrollesd for the course
        List<Integer> enrolledCourseIds = this.studentService.getEnrolledCourseIds(studentId);
        model.addAttribute("enrolledCourseIds", enrolledCourseIds);

        String msg = (String) session.getAttribute("msg");
        if (msg != null) {
            model.addAttribute("msg", msg);
            session.removeAttribute("msg");
        }

        return "student/availableCourses";
    }

    @RequestMapping("/viewCourse/{courseId}")
    public String viewCourseById(@PathVariable("courseId") int courseId, Model model) {
        Course courseById = this.courseService.getCourseById(courseId);
        model.addAttribute("course", courseById);
        return "student/viewCourse";
    }

    // Instead of final enroll → redirect to Razorpay payment page
	/*
	 * @RequestMapping("/enroll/{courseId}") public String
	 * enrollCourse(@PathVariable int courseId, HttpSession session, Model model) {
	 * 
	 * Student student = (Student) session.getAttribute("studentSession"); int
	 * studentId = student.getId();
	 * 
	 * boolean isExist = studentService.existEnrollment(studentId, courseId);
	 * 
	 * if (isExist) { session.setAttribute("msg",
	 * "You already enrolled. You can Re-Enroll."); return
	 * "redirect:/student/availableCourses"; }
	 * 
	 * Course course = courseService.getCourseById(courseId);
	 * 
	 * model.addAttribute("courseId", courseId); model.addAttribute("courseName",
	 * course.getName()); model.addAttribute("amount", course.getPrice());
	 * model.addAttribute("course", course); return "student/startPayment"; }
	 */
    
    
    @RequestMapping("/enroll/{courseId}")
    public String enrollCourse(@PathVariable int courseId, HttpSession session, Model model) {

        Student student = (Student) session.getAttribute("studentSession");
        if (student == null) {
            return "redirect:/student/login";
        }

        int studentId = student.getId();

        boolean isAlreadyEnrolled = studentService.existEnrollment(studentId, courseId);

        Course course = courseService.getCourseById(courseId);

        // Send Course to JSP
        model.addAttribute("course", course);

        // Send reenroll flag to JSP
        model.addAttribute("reenroll", isAlreadyEnrolled);

        // Always open payment page
        return "student/startPayment";
    }


    // CREATE RAZORPAY ORDER API
    @RequestMapping("/createOrder")
    @ResponseBody
    public String createOrder(int amount) {

        try {
            RazorpayClient client = new RazorpayClient(KEY, SECRET);

            JSONObject options = new JSONObject();
            options.put("amount", amount * 100);  
            options.put("currency", "INR");
            //options.put("receipt", "txn_123456");
            options.put("receipt", "txn_" + System.currentTimeMillis());

            Order order = client.orders.create(options);
            return order.toString();  

        } catch (Exception e) {
            e.printStackTrace();
            return "Error creating order";
        }
    }

    // After successful payment — save enrollment
    @RequestMapping("/paymentSuccess/{courseId}")
    public String paymentSuccess(@PathVariable int courseId, HttpSession session) {

        Student student = (Student) session.getAttribute("studentSession");
        int studentId = student.getId();

        studentService.saveEnrollmentDetails(studentId, courseId);

        session.setAttribute("msg", "Payment Successful! Enrollment Completed.");
        return "redirect:/student/availableCourses";
    }

	/*
	 * @RequestMapping("/enrollAgain/{courseId}") 
	 * public StringenrollAgain(@PathVariable int courseId, HttpSession session) { 
	 * Student student = (Student) session.getAttribute("studentSession");
	 *  if (student == null) { return "redirect:/student/login"; }
	 *  studentService.saveEnrollmentDetails(student.getId(), courseId);
	 *  session.setAttribute("msg", "You have enrolled again successfully!");
	 *   return"redirect:/student/availableCourses"; 
	 *   }
	 */

	/*
	 * @RequestMapping("/enrollAgain/{courseId}") public String
	 * enrollAgain(@PathVariable int courseId, Model model, HttpSession session) {
	 * 
	 * Student student = (Student) session.getAttribute("studentSession"); if
	 * (student == null) { return "redirect:/student/login"; }
	 * 
	 * Course course = courseService.getCourseById(courseId);
	 * model.addAttribute("course", course); model.addAttribute("reenroll", true);
	 * // flag to know reenrollment
	 * 
	 * return "student/startPayment"; // open payment page }
	 */

    
    @RequestMapping("/myCourses")
    public String getMyCourses(Model model, HttpSession session) {

        Student student = (Student) session.getAttribute("studentSession");
        int studentId = student.getId();

        List<Enrollment> studentEnrolledCourse = studentService.getEnrollmentByStudentId(studentId);

        List<Course> courseList = new ArrayList<>();
        for (Enrollment e : studentEnrolledCourse) {
            courseList.add(courseService.getCourseById(e.getCourseId()));
        }

        model.addAttribute("studentEnrolledCourse", studentEnrolledCourse);
        model.addAttribute("courseList", courseList);

        return "student/myCourses";
    }

    @RequestMapping("/searchCourses")
    public String searchCourses(@RequestParam("keyword") String keyword, 
                                Model model, HttpSession session) {

        Student student = (Student) session.getAttribute("studentSession");
        int studentId = student.getId();

        // search courses
        List<Course> result = courseService.searchCourse(keyword);

        // enrolled course IDs
        List<Integer> enrolledCourseIds = studentService.getEnrolledCourseIds(studentId);

        // send to JSP
        model.addAttribute("courseList", result);
        model.addAttribute("enrolledCourseIds", enrolledCourseIds);
        model.addAttribute("msg", "Search result for: " + keyword);

        return "student/availableCourses";
    }

    
    @RequestMapping("/myProfile")
    public String getAdminProfilePage(Model model, HttpSession session) {
        Student student = (Student) session.getAttribute("studentSession");
        model.addAttribute("studentSession", student);
        return "student/myProfile";
    }

    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
