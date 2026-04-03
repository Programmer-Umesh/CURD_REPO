package com.sb.demo.controller;

 import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.sb.demo.entity.StudentEntity;
import com.sb.demo.services.StudentImp;
import com.sb.demo.services.StudentSer;
 
@Controller
public class DemoController {
	
	@Autowired
	StudentImp ser;
	 
	
	@GetMapping("/view")
	public String view()
	{
		return "index";
	}
	
	@PostMapping("/add")
	String add(@RequestBody StudentEntity s) {
		return ser.addData(s);	
	}
	
	@PutMapping("/update/{id}")
	String update(@PathVariable int id) {
		return ser.updateData(id);
	}
	
	@DeleteMapping("/delete/{id}")
	String delete(@PathVariable int id) {
		
		return ser.delData(id);
	}
	
	@GetMapping("/show")
	List<StudentEntity> show(){
		return ser.getData();
	}

}
