<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="DBUtility.jsp" %>
<%@ page session="true" %>
<%
	String message = "";
	String error = "";
	
	if("POST".equalsIgnoreCase(request.getMethod())){
		String newPassword = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");
		String email = (String) session.getAttribute("email");
		
		if(newPassword.equals(confirmPassword)){
			try(Connection conn = getConnection()){
				PreparedStatement ps = conn.prepareStatement("UPDATE users SET password=? WHERE email=?");
				ps.setString(1,newPassword);
				ps.setString(2,email);
				int updated = ps.executeUpdate();
				if(updated > 0){
					message = "Password Updated Successfully";
					// Invalidate the session 
					// session.invalidate();
					response.sendRedirect("loginform.jsp");
					return;
				} else{
					error = "Error Updating Password";
				}
			}
			catch(Exception e){
				error = "Error: " + e;
			}
		}
		else{
			error = "Password & Confirm Password should match";
		}
	}
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/BooksStall/src/main/webapp/Images/books.png">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="FormCommonCss.css">
    <title>Reset Password</title>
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
    <div class="form-box login resetPassword" style="height: 500px">
        <h1>Choose New Password</h1>
        <form action="reset_password.jsp" method="post">
            <p class="addionalText">Try including numbers, letters, and punctuation marks for a strong password. </p>
            <div class="input-box">
                <input type="password" name="password" required>
                <label for="password">Enter New Password</label>
                <i class='bx bxs-lock-alt'></i>
            </div>
            <div class="input-box">
                <input type="password" name="confirmPassword" required>
                <label for="confirmPassword">Confirm New Password</label>
                <i class='bx bxs-lock-alt'></i>
            </div>
            <button type="submit" class="btn">Update Password</button>
            <% if(!error.isEmpty()) { %>
			<p style="color: red;  text-align: center; font-size: 12px; margin-top: 10px"><%= error %></p>
			<% } %>
			
			<% if(!message.isEmpty()) { %>
			<p style="color: green; font-weight: bold; text-align: center; font-size: 12px; margin-top: 10px"><%= message %></p>
			<% } %>
            <div class="logreg-link">
                <p>Don't have an account? <a href="registration.jsp" class="register-link">Sign Up</a></p>
            </div>
        </form>
    </div>
</body>

</html>