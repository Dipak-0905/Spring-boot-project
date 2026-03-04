package com.org;

import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

public class EmployeeDao {
	
	JdbcTemplate template;
	
	public void setTemplate(JdbcTemplate tempalte) {
		this.template=tempalte;
	}
	
	public int save(Employee e) {
		String sql = "insert into Employee (rname , salary,cname , city ) values(?,?,?,?)";
		return template.update(sql, e.getRname(), e.getSalary() ,e.getCname(),e.getCity());
	}
	
	public int update(Employee e) {
		String sql = "update Employee set rname=? , salary=? , cname = ? , city=?  where rid=?";
		return template.update(sql, e.getRname(), e.getSalary(),e.getCname(),e.getCity(), e.getRid());
	}
	
	public int delete(int rid) {
		String sql = "delete from Employee where rid=?";
		return template.update(sql, rid);
	}
	
	public Employee getEmployeeId(int rid ) {
		String sql = "select * from Employee where rid=?";
		return template.queryForObject(sql,new BeanPropertyRowMapper<>(Employee.class), rid);
	}
	
	public List<Employee> getEmployees(){
		return template.query("select * from Employee",new BeanPropertyRowMapper<>(Employee.class)
				
);
				
	}

}
