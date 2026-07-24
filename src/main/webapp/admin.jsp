<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import = "dao.EmployeeDao, model.Employee, java.util.List" %>
<%
	List<Employee> list = (List<Employee>)request.getAttribute("list");
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Admin Home</title>
</head>
<body>
	<!-- Header -->
	<jsp:include page="header.jsp"/>
	
	<!-- Hero Section -->
	<div class="container-fluid mt-5">
		<div class="row ">
		
			<!-- Left Empty section-->
			<div class="col-md-2"></div>
	
			<!-- Table section-->
			<div class="col-md-8">
				<div class="card shadow-lg border-0">
					<div class="card-header bg-success text-white">
						<div class="d-flex justify-content-between align-items-center">
							<h3 class="mb-0">Employee Management</h3>
							<h5 class="mb-0">Welcome, <%= session.getAttribute("user") %></h5>
						</div>
					</div>
				
					<div class="card-body">
						<table class="table table-bordered table-hover table-striped">
							<thead class="thead-dark">
								<tr>
									<th>#</th>
									<th>First Name</th>
									<th>Last Name</th>
									<th>User Name</th>
									<th>Password</th>
									<th colspan=2>Action</th>
								</tr>
							</thead>
							
							<% 
								int i = 1;
								for(Employee e : list) { 
							%>
								<tr>
									<td> <%= i++ %></td>
									<td> <%= e.getFirstname() %></td>
									<td> <%= e.getLastname() %></td>
									<td> <%= e.getUsername() %></td>
									<td> <%= e.getPassword() %></td>
									<td> <a href="editEmployee.jsp?u=<%= e.getUsername() %>" class="btn btn-warning btn-sm">Update </a></td>
									<td> <a href="DeleteController?u=<%= e.getUsername() %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this employee?');">Delete </a> </td>
								</tr>
							<% } %>
						</table>
						<div class="text-center mt-3">
							<%
								int currentPage = (Integer)request.getAttribute("currentPage");
								int noOfPages = (Integer)request.getAttribute("noOfPages");
													
								for (int pageNo  = 1; pageNo  <= noOfPages; pageNo++) {
							%>
							
									<a href="AdminController?page=<%= pageNo%>" class="btn btn-success m-1
										<%= currentPage==pageNo ? "active" : "" %>">
										<%= pageNo %>
									</a>
							<%
								}
							%>
							
						</div>
					</div>
					<!-- 
					<div class="card-footer bg-white">
						<div class="text-right">
				    		<a href="register.jsp" class="btn btn-success">+ Add Employee</a>
						</div>
					</div>
					 -->
				</div>
			</div>
			
			<!-- Right Empty Space -->
			<div class="col-md-2"></div>
			
		</div>
	</div>
	
	<!-- Footer -->
	<jsp:include page="footer.jsp"/>
	
</body>
</html>