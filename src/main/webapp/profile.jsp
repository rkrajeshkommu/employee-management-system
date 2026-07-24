<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="dao.EmployeeDao, model.Employee"%>

<%
	String username = (String) session.getAttribute("user");
	EmployeeDao dao = new EmployeeDao();
	Employee emp = dao.getByUserName(username);
%>

<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>My Profile</title>
	</head>
<body>

	<!-- Header -->
	<jsp:include page="header.jsp"/>

	<!-- Profile Section -->
	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-8">
				<div class="card shadow-lg border-0">
					<div class="card-header bg-success text-white">
						<h3 class="mb-0">My Profile</h3>
					</div>
	
					<div class="card-body">
						<table class="table table-bordered">
							<tr>
								<th width="35%">Username</th>
								<td><%=emp.getUsername()%></td>
							</tr>
	
							<tr>
								<th>First Name</th>
								<td><%=emp.getFirstname()%></td>
							</tr>
	
							<tr>
								<th>Last Name</th>
								<td><%=emp.getLastname()%></td>
							</tr>
	
							<tr>
								<th>Role</th>
								<td>Employee</td>
							</tr>
	
							<tr>
								<th>Status</th>
								<td><span class="badge badge-success">Active</span></td>
							</tr>
						</table>
	
						<div class="text-center">
							<a href="home.jsp" class="btn btn-secondary px-4"> 
								<i class="fas fa-arrow-left"></i> Back 
							</a>
						</div>
	
					</div>
				</div>
			</div>
		</div>
	</div>
	
	<!-- Footer -->
	<jsp:include page="footer.jsp"/>

</body>
</html>