package com.nt.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.nt.Dao.EmployeeDao;
import com.nt.Entity.Employee;

@Component
public class EmployeeService {

	@Autowired
	private EmployeeDao dao;
	
	public void register(Employee e) {
		dao.register(e);
	}
	
	public void update(int id, int sal) {
		dao.updatesalary(id, sal);
	}
	
	public  Employee selectById(int id) {
	Employee e=	dao.selectById(id);
	return e;
	}
	
	public List<Employee> selectAll() {
		List<Employee>list=dao.selectAll();
		return list;
	}

	public void updateUser(Employee e) {
		dao.updateUser(e);
	}

	public Employee getDetail(int id) {
		Employee e=dao.getDetail( id);
		return e;
	}
}
