package com.nt.Entity;

import org.springframework.stereotype.Component;

@Component
public class Employee {
private int id;
private String name;
private int sal;
public Employee() {

}

public Employee(int id2, String name2, int sal2) {
	super();
	this.id=id2;
	this.name=name2;
	this.sal=sal2;
}
public int getId() {
	return id;
}
public void setId(int id) {
	this.id = id;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public int getSal() {
	return sal;
}
public void setSal(int sal) {
	this.sal = sal;
}
}
