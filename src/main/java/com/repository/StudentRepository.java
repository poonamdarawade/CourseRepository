package com.repository;

import java.time.LocalDate;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.Admin;
import com.entity.Enrollment;
import com.entity.Student;

@Repository
public class StudentRepository {

	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	/*********************Student Operations******************************************************************/

	@Transactional
	public void registerStudent(Student student) {
		this.hibernateTemplate.save(student);		
	}
	
	/************* check email is exist or not************************************/
	public boolean isEmailExist(String email) {

	    // Check in Student table
	    String hql = "from Student where email = :email";
	    List<Student> listOfStudent = (List<Student>) this.hibernateTemplate.findByNamedParam(hql, "email", email);
	    if (listOfStudent.size() > 0) {
	        return true;
	    }
	    // Check in Admin table
	    hql = "from Admin where email = :email";
	    List<Admin> listOfAdmin = (List<Admin>)this.hibernateTemplate.findByNamedParam(hql, "email", email);
	    if (listOfAdmin.size() > 0) {
	        return true;
	    }
	    return false;
	 }
	
/*****************************get Student by email*******************************************************/	
	public Student getStudentByEmail(String email) {
		 String hql = "from Student where email = :email";
		 List<Student> listOfStudent= (List<Student>) this.hibernateTemplate.findByNamedParam(hql, "email", email);
		 return (!listOfStudent.isEmpty())?listOfStudent.get(0):null;
	}
	
/**************************************************************************************************************/	

	// get All Students
	public List<Student>getAllStudents(){
		List<Student> listOfStudents = this.hibernateTemplate.loadAll(Student.class);
		return listOfStudents;
	}
	
/****************************** Student do Enrollment *******************************************************************************/
	//save enrollment
	
	  @Transactional
	  public void saveEnrollmentDetails(int studentId, int courseId) {
			
			  Enrollment enrollment = new Enrollment(); 
			  enrollment.setStudentId(studentId);
			  enrollment.setCourseId(courseId);
			  enrollment.setEnrollmentDate(LocalDate.now());
			 
		 // Enrollment enrollment = new Enrollment(studentId, courseId, LocalDate.now());
	      this.hibernateTemplate.save(enrollment);
	  }
	  
	  // check student enrolled for same courses   
	  public boolean existEnrollment(int studentId, int courseId) {
		  String hql = "From Enrollment Where studentId =?0 And courseId=?1";
		  List<Enrollment> enrollmentList = (List<Enrollment>) this.hibernateTemplate.find(hql, studentId, courseId );
		  return !enrollmentList.isEmpty();
     }

	  //get courseId from studentId
	  public List<Integer> getCourseIdsByStudent(int studentId) {
		  String hql = "select courseId from Enrollment where studentId = ?0";
	      List<Integer> courseIds = (List<Integer>) hibernateTemplate.find(hql, studentId);
	      return courseIds;	   
	  }
	  
	  // get Enrollment by studentId
	  public  List<Enrollment> getEnrollmentByStudentId(int studentId) {
		  String hql = "from Enrollment where studentId = :studentId";
		  List<Enrollment> enrollmentList = (List<Enrollment>) this.hibernateTemplate.findByNamedParam(hql, "studentId", studentId);
		  return enrollmentList;
	  }
}
