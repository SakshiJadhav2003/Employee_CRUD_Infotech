package com.adhyayan.servicei;

import com.adhyayan.model.Admin;

public interface AdminServiceI {

	void saveAdmin(Admin admin);
	
	Admin checkAdminLogin(String username, String password);
}
