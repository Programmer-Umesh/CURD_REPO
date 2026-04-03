package com.sb.demo.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.sb.demo.entity.StudentEntity;
@Service
public interface StudentSer {
	
	    public String addData(StudentEntity s);
	    public String delData(int id);
	    public String updateData(int id);
	    public List<StudentEntity> getData();

}
