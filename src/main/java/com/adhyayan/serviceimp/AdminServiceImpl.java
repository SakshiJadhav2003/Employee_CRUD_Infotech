package com.adhyayan.serviceimp;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.adhyayan.model.Admin;
import com.adhyayan.repository.AdminRepository;
import com.adhyayan.servicei.AdminServiceI;

@Service
public class AdminServiceImpl implements AdminServiceI {

	
	@Autowired
	AdminRepository adminRepository;
	
	
	@Override
	public void saveAdmin(Admin admin) {
		// TODO Auto-generated method stub
		adminRepository.save(admin);
		
	}

	@Override
	public Admin checkAdminLogin(String username, String password) {
		// TODO Auto-generated method stub
		
		return adminRepository.findByUsernameAndPassword(username, password);
	}

	
}
