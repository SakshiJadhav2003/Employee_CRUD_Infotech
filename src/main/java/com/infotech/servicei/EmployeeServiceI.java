package com.infotech.servicei;

import java.util.List;

import com.infotech.model.Employee;



public interface EmployeeServiceI {

	//abstract method
	public void savaData(Employee s);
	
	public List<Employee> getAllData();
	
	public void deleteData(int id);
	
	public Employee getEmployeeById(int id);
	
	
}
