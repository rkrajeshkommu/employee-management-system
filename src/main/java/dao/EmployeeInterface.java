package dao;

import java.util.List;

import model.Employee;
import model.EmployeeLogin;

public interface EmployeeInterface {

	String insertEmployee(Employee emp);

	String selectByUserName(EmployeeLogin emp);

	List<Employee> selectAllEmployees();

	String deleteByUserName(String username);

	Employee getByUserName(String username);

	String updateByUserName(Employee emp);

	int getTotalRecords();

	List<Employee> getEmployees(int start, int total);
	
	String resetPasswordByUserName(String username, String currentPassword, String newPassword); 
}
