package com.org;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class EmployeeController {
	
	@Autowired
	EmployeeDao dao;
	
	
	@RequestMapping("/Employeeform")
	public String showform(Model m) {
		m.addAttribute("employee" , new Employee());
		return "Employeeform";
		
	}
	
	@RequestMapping(value = "/save" , method = RequestMethod.POST)
	public String save(@ModelAttribute("employee") Employee emp) {
		dao.save(emp);
		return "redirect:/viewsEmployee";
	}
	
	@RequestMapping(value = "/viewsEmployee")
	public String viewsEmployee(Model m) {
		List<Employee> list =dao.getEmployees();
		m.addAttribute("list" , list);
		return "viewsEmployee";
	}
	
	@RequestMapping("/editEmployee/{rid}")
	public String editEmployee(@PathVariable int rid, Model m) {
	    Employee emp = dao.getEmployeeId(rid);
	    m.addAttribute("employee", emp);
	    return "Employeeeditform";
	}

	
	
	@RequestMapping(value = "/editsave",method = RequestMethod.POST)
	public String editsave(@ModelAttribute("employee")Employee emp) {
		dao.update(emp);
		return "redirect:/viewsEmployee";
		
	}
	
	@RequestMapping(value ="/deleteEmployee/{rid}", method = RequestMethod.GET)
	public String delete(@PathVariable int rid) {
		dao.delete(rid);
		return "redirect:/viewsEmployee";
	}

	
	

}
