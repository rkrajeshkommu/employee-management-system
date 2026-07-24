<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% String username = (String)session.getAttribute("user"); %>

<!-- Bootstrap 4 CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
	body{
	    background-color:#f8f9fa;
	}
	
	.navbar-brand{
	    font-size:26px;
	    font-weight:bold;
	}
</style>

<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
    	<% if(username != null) { %>
       		<a class="navbar-brand" href="#"> Employee Management System </a>
        <% } else { %>
        	<a class="navbar-brand" href="index.jsp"> Employee Management System </a>
		<% } %>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
            <% if(username == null) { %> 
                <li class="nav-item">
                    <a class="nav-link" href="register.jsp"> Register </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="login.jsp"> Login </a>
                </li>
            <% } else { %>
                <li class="nav-item dropdown">
					<a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
						data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
						👤 Hi, <strong><%= username %></strong>
					</a>

					<div class="dropdown-menu dropdown-menu-right" aria-labelledby="userDropdown">
						<a class="dropdown-item" href="#">🏠 Dashboard</a>
						<div class="dropdown-divider"></div>
						<a class="dropdown-item text-danger" href="LogoutController">Logout</a>
					</div>
				</li>
                <%} %>
                
            </ul>
        </div>
        
    </div>
</nav>