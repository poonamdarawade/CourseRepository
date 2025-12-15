package com.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Course;
import com.repository.CourseRepository;

@Service
public class CourseService {
	@Autowired
	CourseRepository courseRepository;
	
	// save course
	public void saveCourse(Course course) {
		courseRepository.saveCourse(course);
	}
	
	// get all courses
	public List<Course> getAllCourses(){
		return courseRepository.getAllCourses();
	}

	//get course by id
	public Course getCourseById(int courseId) {
		return courseRepository.getCourseById(courseId);	
	}
	
	//update course
	public void updateCourseData(Course course) {
		this.courseRepository.updateCourseData(course);
	}
	
	//delete course
	public void deleteCourse(Course course) {
		this.courseRepository.deleteCourse(course);
	}
	
	//serch course
	public List<Course> searchCourse(String keyword){
		List<Course> searchCourse = this.courseRepository.searchCourse(keyword);
		return searchCourse;
	}
}
