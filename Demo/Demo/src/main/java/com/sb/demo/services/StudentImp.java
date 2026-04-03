package com.sb.demo.services;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sb.demo.entity.StudentEntity;
import com.sb.demo.repo.StudentRepo;
@Service
public class StudentImp implements StudentSer{
    @Autowired
	StudentRepo repo;
    //@Autowired
	//StudentEntity std;
    
	@Override
	public String addData(StudentEntity s) {
		 repo.save(s);
		return "Data Successfully added in Database....";
	}

	@Override
	public String delData(int id) {
		
		Optional<StudentEntity> s =repo.findById(id);
          
		if(s.isEmpty()) {
			return "Id is Not Prsent ....";
		}
		else {
			repo.deleteById(id);
			
			return "Id is Deleted Successfully ...";
		}
		
	}

	@Override
	public String updateData(int id) {
		Optional<StudentEntity> s =repo.findById(id);
		 StudentEntity std=s.get();
		if(s.isEmpty()) {
			return "Id is Not Prsent ....";
		}
		else {
			 
			 
			std.setName( "xyz");
			std.setMark(12);
			std.setAdd("wer");
			repo.save(std);
			
			return "Data is Updated Successfully ...";
		}
	}

	@Override
	public List<StudentEntity> getData() {
		 
		return repo.findAll();
	}
	

}
