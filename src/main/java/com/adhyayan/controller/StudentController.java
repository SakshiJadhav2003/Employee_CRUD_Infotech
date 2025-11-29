package com.adhyayan.controller;

import java.util.List;
import com.adhyayan.serviceimp.StudentServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.adhyayan.SpringBootCrudAppApplication;
import com.adhyayan.model.Admin;
import com.adhyayan.model.Student;
import com.adhyayan.servicei.AdminServiceI;
import com.adhyayan.servicei.StudentServiceI;

@Controller
public class StudentController {

    private final StudentServiceImpl studentServiceImpl;

   @Autowired
   StudentServiceI studentServiceI;
   
   @Autowired
   AdminServiceI adminServiceI;

    StudentController(StudentServiceImpl studentServiceImpl) {
        this.studentServiceImpl = studentServiceImpl;
    }

	@RequestMapping("/")
	public String homePage() {
		
		
		return "home";
	}
	
	@RequestMapping("/login")
	public String login() {
		
		return "login";
	}
	
	
	//####
	@RequestMapping("/registeradmin")
	public String registerAdminPage() {
		return "registeradmin";  //page for saving admin record
	}
	
	@RequestMapping("/saveadmin")
	public String saveAdmin(@ModelAttribute Admin admin) {
		adminServiceI.saveAdmin(admin);
		return "login";  //redirect back to login page
	}
	
	@RequestMapping("/login1") //action
	public String showloginsuccessPage(@RequestParam("username") String username,@RequestParam("password") String password,Model m) {
//		List<Student> stlist=studentServiceI.getAllData();
//		System.out.println("In Controller...");
//		System.out.println(stlist);
//		m.addAttribute("data", stlist);
//		return "loginsuccess"; 
		
		// 1. Check if this user is an Admin
	    Admin admin = adminServiceI.checkAdminLogin(username, password);
	    
	    if (admin != null) {
	        // ✅ Admin found -> show student table
	        List<Student> stlist = studentServiceI.getAllData();
	        System.out.println("In Controller...");
 		    System.out.println(stlist);
	        m.addAttribute("data", stlist);
	        return "loginsuccess";
	    } else {
	        // ❌ Invalid admin credentials
	        m.addAttribute("error", "Invalid username or password");
	        return "login";
	    }
	}
	//####
	
	
	@RequestMapping("/register")
    public String showRegisterPage() {
        return "register";  
    }
	
	@RequestMapping("/save")
    public String savaData(@ModelAttribute Student s) {
		
	System.out.println("In Controller...");
	System.out.println(s);
	studentServiceI.savaData(s); //control goes to service
        return "home";  
    }
	
	
	@RequestMapping("/delete")
	public String deleteData(@RequestParam("rollno") int rollno, Model m) {
		
		studentServiceI.deleteData(rollno);
		List<Student> stlist=studentServiceI.getAllData();
		m.addAttribute("data", stlist);
		
		return "loginsuccess";
	}
	
	@RequestMapping("/edit")
	public String editPage(@RequestParam("rollno") int rollno,Model m) {
		Student stu=studentServiceI.getStudentByrollno(rollno);
		System.out.println(stu);
		m.addAttribute("st", stu);
		return "edit";
	}
	
	@RequestMapping("/update")
	public String updateData(Model m,@ModelAttribute Student s) {
		
		studentServiceI.savaData(s);
		List<Student> allData=studentServiceI.getAllData();
		m.addAttribute("data", allData);
		return "loginsuccess";
		
	}
	
	@RequestMapping("/studentlogin")
	public String StudentLogin() {
		
		return "studentlogin";
	}
	
	@RequestMapping("/stulogin")
	public String StudentLoginSuccess(@RequestParam("username") String un, @RequestParam("password") String ps,Model m) {
		
		Student st=studentServiceI.studentLogin(un, ps);
		m.addAttribute("s", st);
		if(st!=null) {
			return "studentloginsuccess";
		}
		else {
			return "studentlogin";
		}
	}
	
}
