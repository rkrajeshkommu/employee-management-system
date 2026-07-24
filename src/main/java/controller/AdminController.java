package controller;

import java.io.IOException;
import java.util.List;

import dao.EmployeeDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Employee;

@WebServlet("/AdminController")
public class AdminController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		int page = 1;
        int recordsPerPage = 10;

        if(request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }

        EmployeeDao dao = new EmployeeDao();

		List<Employee> list = dao.getEmployees((page - 1) * recordsPerPage, recordsPerPage);

        int total = dao.getTotalRecords();
        int noOfPages = (int)Math.ceil(total * 1.0 / recordsPerPage);

        request.setAttribute("list", list);
        request.setAttribute("currentPage", page);
        request.setAttribute("noOfPages", noOfPages);

        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
		rd.forward(request, response);
	}

}
