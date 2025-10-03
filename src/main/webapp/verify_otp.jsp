<%-- BooksStall Website --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String error = "";

if ("POST".equalsIgnoreCase(request.getMethod())) {
	int generatedOTP = (int) session.getAttribute("otp");
	String enteredOTP = request.getParameter("otp");
	if (Integer.parseInt(enteredOTP) == generatedOTP) {
		response.sendRedirect("reset_password.jsp");
		return;
	} else {
		error = "Invalid OTP. Please try again.";
	}
}
%>


<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" type="image/png" href="Images/books.png">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>
<link
	href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="FormCommonCss.css">
<title>Verify Password</title>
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
	<div class="form-box login" style="width: 400px; height: 400px;">
		<h1>Verify Password</h1>
		<form action="verify_otp.jsp" method="post">
			<p class="addionalText">Check your email to get your One Time
				Password (OTP). If you need to request a new OTP, go back and
				reselect confirmation</p>
			<div class="input-box">
				<input type="text" name="otp" required> 
				<label for="otp">Verify OTP</label>
				<i class='bx bxs-lock-alt'></i>
			</div>
			<button type="submit" class="btn">Verify-OTP</button>
			<% if (!error.isEmpty()) { %>
			<p style="color: red;"><%=error%></p>
			<% } %>
			<div class="logreg-link">
				<p>Don't have an account? <a href="registration.jsp" class="register-link">Sign Up</a></p>
			</div>
		</form>
	</div>
</body>

</html>