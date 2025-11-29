package com.adhyayan.repository;

import org.springframework.data.repository.CrudRepository;

import com.adhyayan.model.Admin;

public interface AdminRepository extends CrudRepository<Admin, Integer>{

	Admin findByUsernameAndPassword(String username, String password);
}
