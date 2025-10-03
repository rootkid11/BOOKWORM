<%--BoosStall Web Pages & Pages --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="DBUtility.jsp" %>

 <%
 	String email = "";
 	String error = "";
 	if("POST".equalsIgnoreCase(request.getMethod())){
 		email=request.getParameter("email");
 		String password = request.getParameter("password");
 		
 		try(Connection conn = getConnection()){
 			 			
 			PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM users WHERE email=?");
 			pstmt.setString(1,email);
 			ResultSet rs = pstmt.executeQuery();
 			
 			if(rs.next()){
 				String storedPassword = rs.getString("password");
 				String name = rs.getString("name");
 				if(storedPassword.equals(password)){
 					session.setAttribute("user", name);
 					session.setAttribute("email", email);
 					response.sendRedirect("Home.jsp");
 					return;
 				}
 				else{
 					error="Invalid Password";
 				}
 			}
 			else{
 				error="User not found";
 			}
 		}
 		catch(SQLException e){
 			error = "Database Error: " + e;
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
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="FormCommonCss.css">
    <title>Login - BooksStall</title>
    <style>
    	.forgotbtn{
		    color:#2C3930;
		    font-size: 16px;
		    margin-top: 10px;
		    position: relative;
		    left: 225px;
		    text-decoration: none;
		}
		
		.forgotbtn:hover{
		    text-decoration: underline;
		    font-size: 17px;
		    position: relative;
		    left: 215px;
		    transition: ease-in-out 0.5s;
		}
    </style>
    <script type="text/javascript">
		 window.onload = function() {
	            const params = new URLSearchParams(window.location.search);
	            if (params.get('status') === 'success') {
	                alert('Registered Successfully!');
	            }
	        }
	</script>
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
    <div class="form-box login loginFormPage" style="height: 450px;">
        <h1>Login</h1>
        <%if(!error.isEmpty()) { %>
        	<p style="color:red; font-weight: bold;"><%= error %></p>
        <%} %>
        <form action="loginform.jsp" method="post">
            <div class="input-box" style="margin-top: 30px">
                <input type="text" name="email" required>
                <label for="username">Email</label>
                <i class='bx bxs-user'></i>
            </div>
            <div class="input-box" style="margin-top: 30px">
                <input type="password" name="password" required>
                <label for="password">Password</label>
                <i class='bx bxs-lock-alt'></i>
            </div>
            <button type="submit" class="btn">Login</button>
            <a href="forgot.jsp" class="forgotbtn">Forgot Password?</a>
            <div class="logreg-link">
                <p>Don't have an account? <a href="registration.jsp" class="register-link">Sign Up</a></p>
            </div>
        </form>
    </div>
</body>

</html>