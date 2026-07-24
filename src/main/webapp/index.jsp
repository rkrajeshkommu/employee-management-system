<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Employee Management System</title>
	<style>
		body{
		    background:#f8f9fa;
		}
		
		.hero{
		    padding:80px 0;
		}
		
		.hero h1{
		    font-size:48px;
		    font-weight:bold;
		    color:#28a745;
		}
		
		.hero p{
		    font-size:20px;
		    color:#555;
		}
		
		.card{
		    border:none;
		    border-radius:15px;
		}
	</style>
</head>
<body>
	<!-- Header -->
	<jsp:include page="header.jsp"/>

	<!-- Hero Section -->
	<div class="container hero">
	    <div class="row align-items-center">
	        <div class="col-md-6">
	            <h1>Welcome!</h1>
	            <p class="mt-4">
	                A simple Employee Management System built using <strong>Java, JSP, Servlets, JDBC, MySQL, Bootstrap, and Apache Tomcat.</strong>
	            </p>
	            <a href="register.jsp" class="btn btn-success btn-lg mt-3 mr-2">Get Started</a>
	            <a href="login.jsp" class="btn btn-outline-success btn-lg mt-3">Login</a>
	        </div>
	
	        <div class="col-md-6">
	            <div class="card shadow-lg">
	                <div class="card-body text-center">
	                    <img src="./images/profile.png" width="220">
	                    <h3 class="mt-3"> Employee Portal </h3>
	                    <p> Manage employee information securely with CRUD operations. </p>
	                </div>
	            </div>
	        </div>
	    </div>
	</div>

	
	<!-- Features -->
	<div class="container mb-5">
	    <h2 class="text-center mb-5"> Features </h2>
	
	    <div class="row">
	        <div class="col-md-3">
	            <div class="card shadow text-center p-3">
	                <h4>Register</h4>
	                <p>Create a new employee account.</p>
	            </div>
	        </div>
	
	        <div class="col-md-3">
	            <div class="card shadow text-center p-3">
	                <h4>Login</h4>
	                <p>Secure authentication using Servlets.</p>
	            </div>
	        </div>
	
	        <div class="col-md-3">
	            <div class="card shadow text-center p-3">
	                <h4>Manage</h4>
	                <p>Add, Update and Delete employees.</p>
	            </div>
	        </div>
	
	        <div class="col-md-3">
	            <div class="card shadow text-center p-3">
	                <h4>Database</h4>
	                <p>Store employee details in MySQL.</p>
	            </div>
	        </div>
	    </div>
	</div>
			
	<!-- Footer -->
	<jsp:include page="footer.jsp"/>

</body>
</html>