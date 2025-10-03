<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ include file="DBUtility.jsp"%>

<%
String name = "";
String email = "";
String error = "";

if ("POST".equalsIgnoreCase(request.getMethod())) {
	name = request.getParameter("name");
	email = request.getParameter("email");
	String password = request.getParameter("password");
	String confirmPassword = request.getParameter("confirmPassword");

	if (!password.equals(confirmPassword)) {
		error = "Password & Confirm Password should match";
	} else {
		try (Connection conn = getConnection()) {
	PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE email=?");
	ps.setString(1, email);
	ResultSet rs = ps.executeQuery();

	if (rs.next()) {
		error = "User Already Exists!";
	} else {
		PreparedStatement insert = conn.prepareStatement("INSERT INTO users VALUES (?,?,?)");
		insert.setString(1, name);
		insert.setString(2, email);
		insert.setString(3, password);
		insert.executeUpdate();
		response.sendRedirect("loginform.jsp?status=success");
		return;
	}
		} catch (Exception e) {
	error = "Database Error: " + e;
		}
	}
}
%>


<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="icon" type="image/png" href="Images/books.png">
	<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
	<link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="FormCommonCss.css">
	<title>Registration - BooksStall</title>
</head>

<body>
	<header>
		<div>
			<img src="Images/books.png" alt="">
		</div>
		<div>
			<h2>BooksStall</h2>
		</div>
	</header>
	<div class="form-box login " style="height: 500px; width: 750px;">
		<h1>Registration</h1>
		
		<form action="registration.jsp" method="post">
			<div class="input-box" style=" display: flex; align-items: center; justify-content: center;">
				<div class="input-box-ind" >
					<input type="text" name="name" value="<%= name %>" required> <label for="">Name</label>
					<i class="fa-solid fa-keyboard"></i>
				</div>
				<div class="input-box-ind" >
					<input type="text" name="email" value="<%= email %>" required> <label for="">Email</label>
					<i class='bx bxs-envelope'></i>
				</div>
			</div>

			<div class="input-box" style=" display: flex; align-items: center; justify-content: center;">
				<div class="input-box-ind" >
					<input type="password" name="password" required> <label
						for="">Password</label> <i class='bx bxs-lock-alt'></i>
				</div>

				<div class="input-box-ind" >
					<input type="password" name="confirmPassword" required> <label
						for="">Confirm Password</label> <i class='bx bxs-lock-alt'></i>
				</div>
			</div>

			<button type="submit" class="btn">Login</button>
			
			<%-- Printing Error --%>
			<% if (!error.isEmpty()) {  %>
					<p style="color: red; text-align: center; font-size: 12px; margin-top: 10px"><%=error%></p>
			<% }  %>
			<div class="logreg-link">
				<p>
					Already have an account? <a href="loginform.jsp"
						class="register-link">Login</a>
				</p>
			</div>
		</form>
	</div>
</body>

</html>