<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="org.json.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.net.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="books.png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Pacifico&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="books2.css">
    <title>BooksStall-PDF Reader</title>
    <style>
        .searchDiv {
            margin: 15px;
            padding: 10px;
            display: flex;
            justify-content: right
        }

        .searchBox {
            width: 400px;
            padding: 10px;
            background: white;
            border: 2px solid #2C3930;
            border-radius: 50px;
        }

        .searchBox input {
            width: 85%;
            border: none;
            outline: none;
            margin: 5px;
        }

        .searchBox button {
            margin-right:10px;
            background: none;border: none;
        }

        /* Books Section CSS */

        .booksDiv{
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
            padding: 20px;
            
        }

        .book-card {
            width: 270px;
            border: 3px solid black;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 20px 20px 30px rgba(2, 2, 2, 0.25);
            background-color: #fff;
        }

        .book-top {
            background: linear-gradient(135deg, #f9c259, #e89b3c);
            padding: 20px;
            height: 65%;
            text-align: center;
            position: relative;
        }

        .book-top img {
            width: 120px;
            height: auto;
            border: 2px solid black;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
            border-radius: 8px;
        }

        .book-meta {
            margin-top: 15px;
            font-size: 0.85rem;
            color: #4d3e3e;
        }

        .book-meta span {
            display: inline-block;
            margin: 4px 6px;
        }

        .read-button {
            margin-top: 12px;
            display: inline-block;
            padding: 8px 18px;
            background-color: #fff;
            border: none;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .read-button:hover {
            background-color: #3b2c50;
            color: #fff;
        }

        .book-bottom {
            padding: 20px;
            background-color: #fff;
        }

        .book-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: #222;
            margin-bottom: 10px;
        }

        .book-description {
            font-size: 0.85rem;
            color: #666;
            line-height: 1.4;
        }
    </style>
</head>

<body>
    <!-- Header Section -->
    <%@ include file="Header.html" %>

    <!-- Middle Section -->
    <div class="middleSection">
    	<!-- Search Box Code -->
        <div class="searchDiv">
            <div class=searchBox>
            	<form method="get" action="BookSearchServlet">
            		<input type="text" name="query" placeholder="Search Books, Articles, Authors & many more " required>
                	<button><i class="fa-solid fa-magnifying-glass"></i></button>
            	</form> 
            </div>
        </div>
        
		<!-- Books Displaying Code -->
        <div class="booksDiv">
        <%

	        String apiResponse = (String) request.getAttribute("apiResponse");
	        if (apiResponse != null) {
	            JSONObject json = new JSONObject(apiResponse);
	            JSONArray items = json.getJSONArray("items");
	
	            for (int i = 0; i < items.length(); i++) {
	                JSONObject book = items.getJSONObject(i).getJSONObject("volumeInfo");
	                String title = book.optString("title", "No Title");
	                String authors = book.has("authors") ? book.getJSONArray("authors").join(", ") : "Unknown";
	                String thumbnail = book.has("imageLinks") ? book.getJSONObject("imageLinks").optString("thumbnail", "") : "/BooksStall/src/main/webapp/Images/NoImage.png";
        %>
            <div class="book-card">
                <div class="book-top">
                    <img src="<%=thumbnail %>" alt="Book Cover">
                    <div class="book-meta">
                        <span>📚 Fiction</span>
                        <span>⭐ 4.5</span>
                    </div>
                    <button class="read-button">Read Now</button>
                </div>
                <div class="book-bottom">
                    <div class="book-title"><%= title %></div>
                    <div class="book-description"><%= authors %></div>
                </div>
            </div>
	<% 
			}
	    }
	    
	    %>

        </div>
    </div>


    <!-- Footer Section -->
    <%@ include file="Footer.html" %>

    <script>
        function scrollBooks(direction, containerId) {
            const container = document.getElementById(containerId);
            const scrollAmount = 300;
            container.scrollLeft += direction * scrollAmount;
        }
    </script>
</body>

</html>