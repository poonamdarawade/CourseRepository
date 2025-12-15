package com.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Admin;
import com.repository.AdminRepository;

@Service
public class AdminService {
	@Autowired
	AdminRepository adminRepository;
	
	public Admin getAdminByEmailAndPassword(String email, String password) {
		Admin admin = adminRepository.getAdminByEmailAndPassword(email, password);
		return admin;
	}

}
