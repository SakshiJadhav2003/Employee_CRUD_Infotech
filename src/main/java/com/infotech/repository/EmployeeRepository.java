package com.infotech.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.infotech.model.Employee;


@Repository
public interface EmployeeRepository extends CrudRepository<Employee, Integer> {

	
	
}
