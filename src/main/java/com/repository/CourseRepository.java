package com.repository;

import java.util.List;

import javax.persistence.QueryHint;
import javax.transaction.Transactional;

import org.hibernate.Query;
import org.hibernate.Session;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.Course;

@Repository
public class CourseRepository {
	
	 static Session session;
	
	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	/**********************Course Operations***************************************************/
	
	@Transactional
	public void saveCourse(Course course) {
		this.hibernateTemplate.save(course);
	}
	
	// get All courses
	public List<Course> getAllCourses(){
		List<Course> listOfCourse = this.hibernateTemplate.loadAll(Course.class);
		return listOfCourse;
		
	}
  
	//get Course by Id
	public Course getCourseById(int courseId) {
	  Course course = this.hibernateTemplate.get(Course.class, courseId);
	  return course;	
	}

	//update courseData
	@Transactional
	public void updateCourseData(Course course) {
		this.hibernateTemplate.update(course);
	}
	
	@Transactional
	public void deleteCourse(Course course) {
		this.hibernateTemplate.delete(course);
	}
	
	// search course
	
	public List<Course> searchCourse(String keyword) {
		String hql = "FROM Course c WHERE "
	               + "c.name LIKE :kw OR "
	               + "c.description LIKE :kw OR "
	               + "c.duration LIKE :kw OR "
	               + "CONCAT(c.price, '') LIKE :kw";

	    return hibernateTemplate.execute(session -> {

	        Query<Course> query = session.createQuery(hql, Course.class);
	        query.setParameter("kw", "%" + keyword + "%");

	        return query.list();
	    });
	}
	
}
