package controller;

import java.io.IOException;

import dao.EmployeeDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.EmployeeLogin;

@WebServlet("/ChangePasswordController")
public class ChangePasswordController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	String status = "fail";

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("Welcome to Change Password Servlet");
		
		String username = request.getParameter("username");
		String currentPassword = request.getParameter("currentPassword");
		String newPassword = request.getParameter("newPassword");
		String confirmPassword  = request.getParameter("confirmPassword");
		
		if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("msg", "New Password and Confirm Password do not match.");
            RequestDispatcher rd = request.getRequestDispatcher("changePassword.jsp");
            rd.forward(request, response);
            return;
        }
		
		EmployeeLogin e = new EmployeeLogin();
		e.setUsername(username);
		e.setPassword(confirmPassword);
		
		EmployeeDao emp = new EmployeeDao();
		status = emp.resetPasswordByUserName(username, currentPassword, newPassword);
		
		if (status.equals("success")) {
			request.setAttribute("msg", "Password changed successfully.");
			RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("msg", "Current password is incorrect.");
			RequestDispatcher rd = request.getRequestDispatcher("changePassword.jsp");
			rd.forward(request, response);
		}
	}

}
