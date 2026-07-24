package controller;

import java.io.IOException;

import dao.EmployeeDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebInitParam;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Employee;

//@WebServlet("/RegisterController")
@WebServlet(urlPatterns = "/RegisterController", loadOnStartup = 1, initParams = @WebInitParam(name = "developer", value = "Developer: Rajesh Kommu"))
public class RegisterController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	String status = "fail";

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("Welcome to Register Servlet");

		System.out.println(getInitParameter("developer"));

		ServletContext context = getServletContext();
		String project = context.getInitParameter("project");
		System.out.println(project);

		String username = request.getParameter("username");
		String firstname = request.getParameter("firstname");
		String lastname = request.getParameter("lastname");
		String password = request.getParameter("password");

		Employee emp = new Employee();
		emp.setUsername(username);
		emp.setFirstname(firstname);
		emp.setLastname(lastname);
		emp.setPassword(password);

		EmployeeDao empDao = new EmployeeDao();
		status = empDao.insertEmployee(emp);

		if (status.equals("success")) {
			RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
			rd.forward(request, response);
		} else {
			RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
			rd.forward(request, response);
		}

	}

}
