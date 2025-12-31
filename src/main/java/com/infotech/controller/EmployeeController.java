package com.infotech.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.infotech.SpringBootCrudAppApplication;
import com.infotech.model.Employee;
import com.infotech.repository.EmployeeRepository;
import com.infotech.serviceimp.EmployeeServiceImpl;

import org.springframework.web.bind.annotation.RequestMethod;


@Controller
public class EmployeeController {

    private final EmployeeRepository employeeRepository;

    private final SpringBootCrudAppApplication springBootCrudAppApplication;

	//private final EmployeeServiceImpl employeeServiceImpl = null;
	
	@Autowired
	EmployeeServiceImpl employeeServiceI;

    EmployeeController(SpringBootCrudAppApplication springBootCrudAppApplication, EmployeeRepository employeeRepository) {
        this.springBootCrudAppApplication = springBootCrudAppApplication;
        this.employeeRepository = employeeRepository;
    }
	
	@RequestMapping("/")
	public String homePage() {
		
		return "home";
	}
	
	@RequestMapping("/register")
	public String register() {
		return "register";
	}
	
	@RequestMapping("/saveEmployee")
	public String saveData(@ModelAttribute Employee e) {
		System.out.println("In Controller..");
		System.out.println(e);
		employeeServiceI.savaData(e); //control goes to service
		
		return "redirect:/viewEmployee";
	}
	
	@RequestMapping("/viewEmployee")
	public String showData(Model m) {
		List<Employee> eplist=employeeServiceI.getAllData();
	    System.out.println("In Controller...");
		System.out.println(eplist);
		m.addAttribute("data", eplist);
		 
		return "view";
	}

	@RequestMapping("/delete")
	public String deleteData(@RequestParam("id") int id, Model m) {
		
		employeeServiceI.deleteData(id);
		List<Employee> eplist=employeeServiceI.getAllData();
		m.addAttribute("data", eplist);
		
		return "view";
	}
		
	@RequestMapping("/edit")
	public String editData(@RequestParam("id") int id, Model m) {

	    Employee emp = employeeServiceI.getEmployeeById(id);
	    m.addAttribute("emp", emp);

	    return "edit";
	}
		
	@RequestMapping("/update")
	public String updateEmployee(@ModelAttribute Employee e, Model m) {

	    employeeServiceI.savaData(e); // save = update

	    List<Employee> eplist = employeeServiceI.getAllData();
	    m.addAttribute("data", eplist);

	    return "view";
	}
	
	
   
	
}
