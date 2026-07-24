<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="dao.EmployeeDao, model.Employee" %>
<% 
	String username = request.getParameter("u");
	EmployeeDao emp = new EmployeeDao();
	Employee e = emp.getByUserName(username);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Update</title>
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
					<h2 class="text-center mb-4">Employee Edit Form</h2>
					
					<form name="update" action="UpdateController" method="post">				
						<div class="form-row">
							<div class="form-group col-md-6">
								<label>User Name :</label> 
								<input type="text" class="form-control" name="username" id="username" value="<%= e.getUsername()%>" readonly>
							</div>
						
							<div class="form-group col-md-6">
								<label>First Name :</label> 
								<input type="text" class="form-control" name="firstname" id="firstname" value="<%= e.getFirstname()%>">
							</div>
						</div>
						
						<div class="form-row">
							<div class="form-group col-md-6">
								<label>Last Name :</label> 
								<input type="text" class="form-control" name="lastname" id="lastname" value="<%= e.getLastname()%>">
							</div>
						
							<div class="form-group col-md-6">
								<label>Password :</label> 
								<input type="text" class="form-control" name="password" id="password" value="<%= e.getPassword()%>">	
							</div>
						</div>
						 
						<div class="text-center mt-3">
							<button type="submit" class="btn btn-success px-5">Update</button>
						</div>
						<%String uname = (String)session.getAttribute("user"); %>
						<p class="text-center mt-3 mb-0">
						    Don't want to update?
						    <% if(uname.equals("admin"))  { %>
						    	<a href="AdminController">Cancel</a>
						    <%} else { %>
						    	<a href="home.jsp">Cancel</a>
						    <% } %>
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