package com.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.Admin;

@Repository
public class AdminRepository {
	
	@Autowired
	HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
   /*********************************************************************/
	public Admin getAdminByEmailAndPassword(String email, String password) {
		String hql = "From Admin where email=?0 And password=?1";
		List<Admin> listOfAdmin = (List<Admin>) this.hibernateTemplate.find(hql, email, password);
		return (listOfAdmin.isEmpty()) ? null : listOfAdmin.get(0);		
	}

	/*******************************************************************************************/
}
