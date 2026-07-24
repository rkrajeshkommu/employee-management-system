<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Admin</title>
</head>
<body>

	<!-- Header -->
	<jsp:include page="header.jsp" />

	<!-- Contact Section -->
	<div class="container-fluid mt-5">
		<div class="row">

			<!-- Left Empty Space -->
			<div class="col-md-2"></div>

			<!-- Contact Card -->
			<div class="col-md-8">
				<div class="card shadow-lg border-0 rounded-lg">
					<div class="card-header bg-success text-white text-center">
						<h3>Contact Administrator</h3>
					</div>

					<div class="card-body">
						<div class="text-center mb-4">
							<i class="fas fa-user-shield fa-5x text-success"></i>
							<h4 class="mt-3">System Administrator</h4>
							<p class="text-muted">
								Need help? Feel free to contact the administrator.
							</p>
						</div>

						<table class="table table-bordered">
							<tr>
								<th width="35%">Name</th>
								<td>Admin</td>
							</tr>

							<tr>
								<th>Email</th>
								<td>admin@gmail.com</td>
							</tr>

							<tr>
								<th>Phone</th>
								<td>+91 98765 43210</td>
							</tr>

							<tr>
								<th>Office Timing</th>
								<td>Monday - Friday (9:30 AM - 6:30 PM)</td>
							</tr>

							<tr>
								<th>Office Address</th>
								<td>
									Software Solutions<br>
									Hitech City,<br>
									Hyderabad - 500081
								</td>
							</tr>
						</table>

						<div class="text-center mt-4">
							<a href="mailto:admin@gmail.com"
								class="btn btn-success mr-2">
								<i class="fas fa-envelope"></i> Email Admin
							</a>

							<a href="home.jsp"
								class="btn btn-secondary px-4">
								<i class="fas fa-arrow-left"></i> Back
							</a>
						</div>
					</div>
				</div>
			</div>

			<!-- Right Empty Space -->
			<div class="col-md-2"></div>

		</div>
	</div>

	<!-- Footer -->
	<jsp:include page="footer.jsp" />

</body>
</html>