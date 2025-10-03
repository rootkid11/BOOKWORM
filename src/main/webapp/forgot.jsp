<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.Random"%>
<%@ page
	import="jakarta.mail.*, jakarta.mail.internet.*, java.util.Properties"%>
<%@ page import="java.io.*"%>
<%@ page session="true"%>

<%
	String error="";
	String success="";
	
	if("POST".equalsIgnoreCase(request.getMethod())){
		String email = request.getParameter("email");
		
		// Generate 6-digit OTP
		Random random = new Random();
		int otp = 100000 + random.nextInt(900000);
		
		// Save OTP and email in session
		session.setAttribute("otp", otp);
		session.setAttribute("email", email);
		
		// Email sending code
		String to = email;
		String from = "amannainani07@gmail.com";
		String host = "smtp.gmail.com";
		
		Properties props = new Properties();
		props.put("mail.smtp.host", host);
		props.put("mail.smtp.port", "587");
		props.put("mail.smtp.auth", "true");
		props.put("mail.smtp.starttls.enable", "true");
		
		Session mailSession = Session.getInstance(props,new Authenticator(){
			protected PasswordAuthentication getPasswordAuthentication(){
				return new PasswordAuthentication("amannainani07@gmail.com", "sxhh uxge weuf ccfq");
			}
		});
		
		try{
			MimeMessage message = new MimeMessage(mailSession);
			message.setFrom(new InternetAddress(from));
			message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
			message.setSubject("Your One Time Password (OTP) for Secure Account Verification");
			message.setText("Dear User,\n\n" +
            	    "Your OTP for resetting your password is: " + otp + "\n\n" +
            	    "Please use this OTP within 10 minutes to complete your verification.\n\n" +
            	    "Thank you,\n" +
            	    "Web Application Team");
			
			Transport.send(message);
			success="OTP sent successfully! Check your email";
			response.sendRedirect("verify_otp.jsp");
			return;
		} catch (MessagingException mex){
			error = "Failed to send email: " + mex;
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
<title>Forgot Password</title>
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
	<div class="form-box login forgotFormPage" style="width: 400px; height: 380px;">
		<h1>Forgot Password</h1>
		<form action="forgot.jsp" method="post">
			<p class="addionalText">Enter the email associated with your
				account to change your password</p>
			<div class="input-box">
				<input type="email" name="email" required> <label for="">Email</label>
				<i class='bx bxs-user'></i>
			</div>
			<button type="submit" class="btn">Send OTP</button>
			<% if(!error.isEmpty()) { %>
			<p style="color: red;"><%= error %></p>
			<% } %>

			<% if(!success.isEmpty()) { %>
			<p style="color: green;"><%= success %></p>
			<% }%>

			<div class="logreg-link">
				<p>
					Don't have an account? <a href="registration.jsp"
						class="register-link">Sign Up</a>
				</p>
			</div>
		</form>
	</div>
</body>

</html>