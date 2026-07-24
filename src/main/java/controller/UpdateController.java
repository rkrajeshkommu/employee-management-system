package controller;

import java.io.IOException;

import dao.EmployeeDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Employee;

@WebServlet("/UpdateController")
public class UpdateController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	String status = "fail";

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("Welcome to Update Servlet");

		String username = request.getParameter("username");
		String firstname = request.getParameter("firstname");
		String lastname = request.getParameter("lastname");
		String password = request.getParameter("password");

		Employee emp = new Employee();
		emp.setUsername(username);
		emp.setFirstname(firstname);
		emp.setLastname(lastname);
		emp.setPassword(password);

		EmployeeDao e = new EmployeeDao();
		status = e.updateByUserName(emp);

		if (status.equals("success")) {
			HttpSession session = request.getSession();
			session.setAttribute("user", username);

			if (username.equals("admin")) {
				response.sendRedirect("AdminController");
			} else {
				RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
				rd.forward(request, response);
			}
		} else {
			RequestDispatcher rd = request.getRequestDispatcher("editEmployee.jsp");
			rd.forward(request, response);
		}
	}

}
