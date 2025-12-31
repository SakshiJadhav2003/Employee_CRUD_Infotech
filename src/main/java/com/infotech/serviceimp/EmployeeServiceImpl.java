package com.infotech.serviceimp;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.infotech.controller.EmployeeController;
import com.infotech.model.Employee;
import com.infotech.repository.EmployeeRepository;
import com.infotech.servicei.EmployeeServiceI;


@Service
public class EmployeeServiceImpl implements EmployeeServiceI {

	@Autowired
	EmployeeRepository employeeRepository;

    @Override
	public void savaData(Employee e) {
		// TODO Auto-generated method stub
		System.out.println("In Serive..");
		System.out.println(e);
		employeeRepository.save(e);  //control goes to repository
	}

	@Override
	public List<Employee> getAllData() {
		// TODO Auto-generated method stub
		List<Employee> eplist= (List<Employee>) employeeRepository.findAll();
		System.out.println("In Service...");
		System.out.println(eplist);
		return eplist;
	}

	@Override
	public void deleteData(int id) {
		// TODO Auto-generated method stub
		employeeRepository.deleteById(id);
		
	} 

	@Override
    public Employee getEmployeeById(int id) {
        return employeeRepository.findById(id).get();
    }
	
	

}
