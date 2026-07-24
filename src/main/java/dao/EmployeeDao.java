package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Employee;
import model.EmployeeLogin;
import utility.DBConnection;

public class EmployeeDao implements EmployeeInterface {

	String status = "fail";
	Connection con = null;
	DBConnection db = new DBConnection();

	@Override
	public String insertEmployee(Employee emp) {
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("insert into employee values (?, ?, ?, ?)");
			ps.setString(1, emp.getUsername());
			ps.setString(2, emp.getFirstname());
			ps.setString(3, emp.getLastname());
			ps.setString(4, emp.getPassword());

			int n = ps.executeUpdate();

			if (n > 0) {
				status = "success";
			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

	@Override
	public String selectByUserName(EmployeeLogin emp) {
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select * from employee where username = ? and password = ?");
			ps.setString(1, emp.getUsername());
			ps.setString(2, emp.getPassword());

			ResultSet rs = ps.executeQuery();
			int count = 0;
			while (rs.next()) {
				count++;
			}

			if (count > 0) {
				status = "success";
			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

	@Override
	public List<Employee> selectAllEmployees() {
		List<Employee> list = new ArrayList<>();
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select * from employee");
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Employee emp = new Employee();
				emp.setUsername(rs.getString("username"));
				emp.setFirstname(rs.getString("firstname"));
				emp.setLastname(rs.getString("lastname"));
				emp.setPassword(rs.getString("password"));
				list.add(emp);
			}

		} catch (Exception e) {
			System.out.println(e);
		}

		return list;
	}

	@Override
	public String deleteByUserName(String username) {
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("delete from employee where username = ?");
			ps.setString(1, username);
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

	@Override
	public Employee getByUserName(String username) {
		Employee emp = null;
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select * from employee where username = ?");
			ps.setString(1, username);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				emp = new Employee();
				emp.setUsername(rs.getString("username"));
				emp.setFirstname(rs.getString("firstname"));
				emp.setLastname(rs.getString("lastname"));
				emp.setPassword(rs.getString("password"));
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return emp;
	}

	@Override
	public String updateByUserName(Employee emp) {
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement(
					"update employee set firstname = ?, lastname = ?, password = ? where username = ?");
			ps.setString(1, emp.getFirstname());
			ps.setString(2, emp.getLastname());
			ps.setString(3, emp.getPassword());
			ps.setString(4, emp.getUsername());

			int n = ps.executeUpdate();

			if (n > 0) {
				status = "success";
			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

	@Override
	public int getTotalRecords() {
		int count = 0;
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select count(*) from employee");
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				count = rs.getInt(1);
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return count;
	}

	@Override
	public List<Employee> getEmployees(int start, int total) {
		List<Employee> list = new ArrayList<>();
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select * from employee limit ?, ?");
			ps.setInt(1, start);
			ps.setInt(2, total);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				Employee emp = new Employee();
				emp.setUsername(rs.getString("username"));
				emp.setFirstname(rs.getString("firstname"));
				emp.setLastname(rs.getString("lastname"));
				emp.setPassword(rs.getString("password"));
				list.add(emp);
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return list;
	}

	@Override
	public String resetPasswordByUserName(String username, String currentPassword, String newPassword) {
		con = db.getConnecton();
		try {
			PreparedStatement ps = con.prepareStatement("select * from employee where username = ? and password = ?");
			ps.setString(1, username);
			ps.setString(2, currentPassword);
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				PreparedStatement ps1 = con.prepareStatement("update employee set password = ? where username = ?");
				ps1.setString(1, newPassword);
				ps1.setString(2, username);
				
				int n = ps1.executeUpdate();
				
				if (n > 0) {
					status = "success";
				}
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

}
