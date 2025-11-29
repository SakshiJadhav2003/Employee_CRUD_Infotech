package com.adhyayan.serviceimp;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.adhyayan.model.Student;
import com.adhyayan.repository.StudentRepository;
import com.adhyayan.servicei.StudentServiceI;

@Service
public class StudentServiceImpl implements StudentServiceI {

	@Autowired
	StudentRepository studentRepository;
	
	@Override
	public void savaData(Student s) {
		// TODO Auto-generated method stub
		System.out.println("In Service...");
		System.out.println(s);
		studentRepository.save(s);  //control goes to repository
		
		
	}

	@Override
	public List<Student> getAllData() {
		// TODO Auto-generated method stub
		List<Student> stlist= (List<Student>) studentRepository.findAll();
		System.out.println("In Service...");
		System.out.println(stlist);
		return stlist;
	}

	@Override
	public void deleteData(int rollno) {
		// TODO Auto-generated method stub
		studentRepository.deleteById(rollno);
		
	}

	@Override
	public Student getStudentByrollno(int rollno) {
		// TODO Auto-generated method stub
		Student st=studentRepository.findById(rollno).get();
		return st;
	}

	@Override
	public Student studentLogin(String username, String password) {
		// TODO Auto-generated method stub
		
		return studentRepository.findByUsernameAndPassword(username, password);
	}

}
