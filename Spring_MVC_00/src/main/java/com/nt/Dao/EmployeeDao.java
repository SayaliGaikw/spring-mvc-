package com.nt.Dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.nt.EmployeeMapper;
import com.nt.Entity.Employee;
@Component
public class EmployeeDao {

	@Autowired
private JdbcTemplate template;
	
	public void register(Employee e) {
		Object[] args= {e.getId(),e.getName(),e.getSal()};
	int result=template.update("insert into emp values(?,?,?)",args);
	System.out.println(result+""+"Record added");
	}
	
	public void updatesalary(int id , int sal) {
System.out.println(id+" "+sal);
Object[] args= {sal,id};
  int result=  template.update("update emp set sal=? where id=?",args);
	System.out.println(result+"Record updated");
}

	public Employee selectById(int id) {
		Object[] args= {id};
	Employee e=	template.queryForObject("Select * from emp where id=?",new EmployeeMapper(),args);
		return e;
	}

	public List<Employee> selectAll() {
		List<Employee> list=template.query("select * from emp", new EmployeeMapper());
		return list;
	}

	public void updateUser(Employee e) {
	Object[] args= {e.getName(),e.getSal(),e.getId()};
	template.update("update emp set name=?, sal=? where id=?",args);
		
	}

	public Employee getDetail(int id) {
	Object[]args= {id};
Employee e=	template.queryForObject("select*from emp where id=?" ,new EmployeeMapper(),args);
		return e;
	}

	
}