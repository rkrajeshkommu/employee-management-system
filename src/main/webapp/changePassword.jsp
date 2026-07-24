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
	<title>Change Password</title>
</head>
<body>
	<!-- Header -->
	<jsp:include page="header.jsp" />

	<!-- Hero Section -->
	<div class="container-fluid mt-5">
		<div class="row">

			<!-- Left Empty Space -->
			<div class="col-md-3"></div>
			
			<!-- Update Form-->
			<div class="col-md-6">
				<div class="card shadow-lg border-0 rounded-lg p-4">
					<h2 class="text-center mb-4">Password Reset</h2>
					
					<%
						String msg = (String) request.getAttribute("msg");
						if(msg != null) {
					%>
						<div class="alert alert-info text-center">
							<%= msg %>
						</div>
					<%
						}
					%>
					
					<form name="update" action="ChangePasswordController" method="post">				
						<div class="form-row">
							<div class="form-group col-md-6">
								<label>User Name :</label> 
								<input type="text" class="form-control" name="username" id="username" value="<%= emp.getUsername()%>" readonly>
							</div>
							
							<div class="form-group col-md-6">
								<label>Current Password :</label> 
								<input type="password" class="form-control" name="currentPassword" id="currentPassword" placeholder="Current Password" required>
							</div>
						</div>
						
						<div class="form-row">
							<div class="form-group col-md-6">
								<label>New Password :</label> 
								<input type="password" class="form-control" name="newPassword" id="newPassword" placeholder="New Password" required>
							</div>
							
							<div class="form-group col-md-6">
								<label>Confirm New Password :</label> 
								<input type="password" class="form-control" name="confirmPassword" id="confirmPassword" placeholder="Confirm New Password" required>	
							</div>
						</div>
						
						<div class="text-center mt-3">
							<button type="submit" class="btn btn-success px-5">Change Password</button>
						</div>
						
						<p class="text-center mt-3 mb-0">
						    Don't want to change?
						    	<a href="home.jsp">Cancel</a>
						</p>
					</form>
				</div>
			</div>
			
			<!-- Right Empty Space -->
			<div class="col-md-3"></div>
			
		</div>
	</div>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

</body>
</html>