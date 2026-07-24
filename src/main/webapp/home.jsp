<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="dao.EmployeeDao, model.Employee" %>
<% 
	String username = (String) session.getAttribute("user");
	EmployeeDao dao = new EmployeeDao();
	Employee emp = dao.getByUserName(username);
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>User Home</title>
	<style>
		.card i {
			font-size: 40px;
			margin-bottom:15px;
		}
	</style>
</head>
<body>
	<!-- Header -->
	<jsp:include page="header.jsp"/>
	
	<!-- Hero Section -->
	<div class="container-fluid mt-5">
		<div class="row"> 
		
			<!-- Left Empty section-->
			<div class="col-md-2"></div>
			
			<!-- Card Section -->
			<div class="col-md-8">
			
				<!-- Welcome Card -->
				<div class="card shadow-lg mb-4">
					<div class="card-body text-center bg-success text-white rounded">
						<h2>Welcome, <%= emp.getFirstname() %> 👋 </h2>
						<p class="mb-0">Welcome to the Employee Management System.</p>
					</div>
				</div>
				
				<!-- Quick Actions -->
				<div class="row">
					<div class="col-md-6 mb-4">
						<div class="card shadow h-100">
							<div class="card-body text-center">
								<i class="fas fa-user text-primary"></i>
								<h4>My Profile</h4>
								<p>View your profile details.</p>
								<a href="profile.jsp" class="btn btn-primary">View Profile</a>
							</div>
						</div>
					</div>
					
					<div class="col-md-6 mb-4">
						<div class="card shadow h-100">
							<div class="card-body text-center">
								<i class="fas fa-user-edit text-warning"></i>
								<h4>Update Profile</h4>
								<p>Edit your profile information.</p>
								<a href="editEmployee.jsp?u=<%= emp.getUsername() %>" class="btn btn-warning text-white">Update</a>
							</div>
						</div>
					</div>
				</div>
				
				<div class="row">
					<div class="col-md-6 mb-4">
						<div class="card shadow h-100">
							<div class="card-body text-center">
								<i class="fas fa-lock text-danger"></i>
								<h4>Change Password</h4>
								<p>Keep your account secure.</p>
								<a href="changePassword.jsp" class="btn btn-danger">Change Password</a>
							</div>
						</div>
					</div>
					
					<div class="col-md-6 mb-4">
						<div class="card shadow h-100">
							<div class="card-body text-center">
								<i class="fas fa-headset text-info"></i>
								<h4>Contact Admin</h4>
								<p>Need any help? Contact the administrator.</p>
								<a href="contact.jsp" class="btn btn-info">Contact</a>
							</div>
						</div>
					</div>
				</div>
				
				<!-- Employee Details -->
				<div class="card shadow mb-4">
					<div class="card-header bg-success text-white">
						<h4 class="mb-0">My Information</h4>
					</div>
					
					<div class="card-body">
						<table class="table table-bordered">
							<tr>
								<th width="30%">First Name</th>
								<td><%= emp.getFirstname() %></td>
							</tr>
							
							<tr>
								<th>Last Name</th>
								<td><%= emp.getLastname() %></td>
							</tr>
			
							<tr>
								<th>Username</th>
								<td><%= emp.getUsername() %></td>
							</tr>
							
							<tr>
								<th>Role</th>
								<td>Employee</td>
							</tr>
			
							<tr>
								<th>Status</th>
								<td>
									<span class="badge badge-success">Active</span>
								</td>
							</tr>
						</table>
					</div>
				</div>
				
				<!-- Notice -->
				<div class="card shadow mb-4">
					<div class="card-header bg-info text-white">
						<h4 class="mb-0">Announcements</h4>
					</div>
			
					<div class="card-body">
						<ul>
							<li>Welcome to the Employee Management System.</li>
							<li>Office Timing : 9:30 AM - 6:30 PM</li>
							<li>Please keep your profile updated.</li>
						</ul>
					</div>
				</div>
				
				<!-- Quote -->
				<div class="card shadow mb-5">
					<div class="card-body text-center">
						<h5>"Success is the sum of small efforts repeated day after day."</h5>
						<small class="text-muted">- Robert Collier</small>
					</div>
				</div>
				
			</div>
			
			<!-- Right Empty section-->
			<div class="col-md-2"></div>
			
		</div>
	</div>
	
	<!-- Footer -->
	<jsp:include page="footer.jsp"/>
	
</body>
</html>