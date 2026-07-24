<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>User Registration</title>
</head>
<body>
	<!-- Header -->
	<jsp:include page="header.jsp"/>
	
	<!-- Hero Section -->
	<div class="container-fluid mt-5">
		<div class="row ">

			<!-- Left Empty Space -->
			<div class="col-md-3"></div>

			<!-- Registration Form -->
			<div class="col-md-6">
				<div class="card shadow-lg border-0 rounded-lg p-4">
					<h2 class="text-center mb-4">Registration Form</h2>
					
					<form name="registration" action="RegisterController" method="post">
						<div class="form-row">
							<div class="form-group col-md-6">
								<label>First Name</label> 
								<input type="text" class="form-control" name="firstname" id="firstname" placeholder="Enter First Name" required>
							</div>

							<div class="form-group col-md-6">
								<label>Last Name</label> 
								<input type="text" class="form-control" name="lastname" id="lastname" placeholder="Enter Last Name" required>
							</div>
						</div>

						<div class="form-row">
							<div class="form-group col-md-6">
								<label>Username</label> 
								<input type="text" class="form-control" name="username" id="username" placeholder="Enter Username" required>
							</div>

							<div class="form-group col-md-6">
								<label>Password</label> 
								<input type="password" class="form-control" name="password" id="password" placeholder="Enter Password" required>
							</div>
						</div>

						<div class="text-center mt-3">
							<button type="submit" class="btn btn-success px-5">Register</button>
						</div>
						
						<p class="text-center mt-3 mb-0">
						    Already have an account?
						    <a href="login.jsp">Login</a>
						</p>
					</form>
				</div>
			</div>

			<!-- Right Empty Space -->
			<div class="col-md-3"></div>

		</div>
	</div>
	
	<!-- Footer -->
	<jsp:include page="footer.jsp"/>
	
</body>
</html>