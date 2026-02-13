package com.nt;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.nt.Dao.EmployeeDao;
import com.nt.Entity.Employee;
import com.nt.Service.EmployeeService;
@Controller
public class HomeController {
	@Autowired
	EmployeeService service;
	
@RequestMapping("/")
	public String indexPage() {
		return"index";
	}
	
	@RequestMapping("/register-form")
	public String register() {
		return"Register";
	}
     @RequestMapping("/add-user")
	public String register(@ModelAttribute Employee e) {
    	 System.out.println(e.getId()+" "+e.getName()+" "+e.getSal());
		service.register(e);
		return "result";
	}
     
     @RequestMapping("/update-user")
     public String update() {
    	 return"updateform";
     }
     @RequestMapping("/update-salary")
     public String updatesalary(@RequestParam("id")int i, @RequestParam("sal")int salary ) {
    	service.update(i,salary);
    	return "updateresult";
     }
     
     @RequestMapping("/select-record")
     public String selectUser() {
    	 return"SelectForm";
     }
     @RequestMapping("/select-user")
     public String selectById(@RequestParam int id, Model model) {
    	Employee e= service.selectById(id);
    	model.addAttribute("emp",e);
    	 return"recordbyid";
     }
    @RequestMapping("/select-all") 
   public String selectAll(Model model) {
	   List<Employee>list=service.selectAll();
	   model.addAttribute("emplist",list);
	   return "displayall";
   }
    
    @RequestMapping("/update-account-form")
    public String updateAccount(@RequestParam int id,Model model) {
    	Employee e=service.getDetail(id);
    	model.addAttribute("emp",e);
    return"updatedetails";	
    }
    
    @RequestMapping("/update-account")
    public String  updateUser(@ModelAttribute  Employee e ,Model model) {
    	service.updateUser(e);
    	return "redirect:select-all";
    }
    }


