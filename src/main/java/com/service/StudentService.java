package com.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Enrollment;
import com.entity.Student;
import com.repository.StudentRepository;

@Service
public class StudentService {
	@Autowired
	StudentRepository studentRepository;

	public void registerStudent(Student student) {
		studentRepository.registerStudent(student);	
	}

	public boolean isEmailExist(String email) {
		return studentRepository.isEmailExist(email);	
	}

	public Student getStudentByEmail(String email) {
		return studentRepository.getStudentByEmail(email);	
	}
	
	public List<Student>getAllStudents(){
		return studentRepository.getAllStudents();	
	}
	
	public void saveEnrollmentDetails(int studentId, int courseId) {
		this.studentRepository.saveEnrollmentDetails(studentId, courseId);
	}
	
	  public boolean existEnrollment(int studentId, int courseId) {
		 return this.studentRepository.existEnrollment(studentId, courseId);
	  }

	  public List<Integer> getEnrolledCourseIds(int studentId) {
		return this.studentRepository.getCourseIdsByStudent(studentId);
	  }
	  
	  public  List<Enrollment> getEnrollmentByStudentId(int studentId) {
		  return this.studentRepository.getEnrollmentByStudentId(studentId);
	  }


}
