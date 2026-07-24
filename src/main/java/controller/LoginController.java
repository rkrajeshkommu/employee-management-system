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
import model.EmployeeLogin;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	String status = "fail";

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		System.out.println("Welcome to Login Servlet");

		String username = request.getParameter("username");
		String password = request.getParameter("password");

		EmployeeLogin emp = new EmployeeLogin();
		emp.setUsername(username);
		emp.setPassword(password);

		EmployeeDao empDao = new EmployeeDao();
		status = empDao.selectByUserName(emp);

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
			RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
			rd.forward(request, response);
		}

	}

}
