package com.adhyayan.servicei;

import java.util.List;

import com.adhyayan.model.Student;

public interface StudentServiceI {

	//abstract method
	public void savaData(Student s);
	
	public List<Student> getAllData();
	
	public void deleteData(int rollno);
	
	public Student getStudentByrollno(int rollno);
	
	public Student studentLogin(String username, String password);
}
