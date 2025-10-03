<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<link rel="icon" type="image/png" href="Images/books.png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Pacifico&display=swap" rel="stylesheet">
	<title>Insert title here</title>
	<style type="text/css">
		.searchDiv{
			margin: 15px;
			padding: 10px;
            display: flex;
            justify-content: right
		}
		.searchBox{
            width: 400px;
            padding: 10px;
			background: white;
			border: 2px solid #2C3930;
			border-radius: 50px;
		}
		
		.searchBox input{
            width: 85%;
			border: none;
			outline: none;
            margin: 5px;
		}

		.searchBox i{
			margin: 10px;
		}
		.trending-book-container, 
		.business-book-container,
		.education-book-container {
		    background: #3F4F44;
		    border-radius: 10px;
		    padding: 0px 20px 10px;
		    margin: 20px auto;
		    max-width: 95%;
		    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
		    overflow: hidden;
		    position: relative;
		}
		
		.container-heading {
		    margin-top: 0px;
		    color: #fff;
		    font-size: 28px;
		    font-weight: 600;
		    margin-bottom: 20px;
		    text-align: left;
		    letter-spacing: 1px;
		}
		
		.scroll-wrapper {
		    position: relative;
		    display: flex;
		    align-items: center;
		}
		
		.container {
		    display: flex;
		    overflow-x: auto;
		    scroll-behavior: smooth;
		    gap: 20px;
		    padding: 10px 0;
		    scrollbar-width: none;
		    /* Firefox */
		}
		
		.container::-webkit-scrollbar {
		    display: none;
		    /* Chrome, Safari */
		}
		
		.container-item {
		    flex: 0 0 auto;
		    background: #A27B5C;
		    border-radius: 15px;
		    text-align: center;
		    padding: 15px;
		    width: 180px;
		    height: 280px;
		    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.25);
		    transition: transform 0.3s ease, box-shadow 0.3s;
		}
		
		.container-item:hover {
		    transform: translateY(-10px);
		    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
		}
		
		.container img {
		    height: 200px;
		    width: 150px;
		    object-fit: cover;
		    border: black solid 3px;
		    border-radius: 10px;
		    margin-bottom: 10px;
		}
		
		.container-item h4 {
		    margin: 5px 0 3px;
		    font-size: 16px;
		    color: #fff;
		    font-weight: bold;
		}
		
		.container-item p {
		    margin: 0;
		    font-size: 14px;
		    color: #f2f2f2;
		}
		
		.scroll-btn {
		    background-color: rgba(255, 255, 255, 0.8);
		    border: none;
		    font-size: 24px;
		    padding: 10px 14px;
		    border-radius: 50%;
		    cursor: pointer;
		    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.3);
		    transition: background 0.3s;
		}
		
		.scroll-btn:hover {
		    background-color: #eee;
		}
		
		.scroll-btn.left {
		    position: absolute;
		    left: 5px;
		    top: 50%;
		    transform: translateY(-50%);
		    z-index: 10;
		}
		
		.scroll-btn.right {
		    position: absolute;
		    right: 5px;
		    top: 50%;
		    transform: translateY(-50%);
		    z-index: 10;
		}
		
		.more-link {
		    text-align: right;
		    margin-top: 5px;
		    margin-right: 10px;
		}
		
		.more-link a {
		    font-size: 15px;
		    color: #f0e5d8;
		    text-decoration: none;
		    font-weight: 500;
		    transition: color 0.3s ease;
		}
		
		.more-link a:hover {
		    color: #fff;
		    text-decoration: underline;
		}
	</style>
</head>
<body>
	<%@ include file="Header.html" %>
	
	<!-- Middle Section -->
    <div class="middleSection">
		<div class="searchDiv">
			<div class=searchBox>
				<input type="text" placeholder="Search Books, Articles, Authors & many more ">
				<i class="fa-solid fa-magnifying-glass"></i>
			</div> 
		</div>

        <div class="booksDiv">
            <!-- Slider 1st -->
            <div class="trending-book-container">
                <div class="container-heading">
                    <h3>Trending Books</h3>
                </div>
        
                <div class="scroll-wrapper">
                    <button class="scroll-btn left" onclick="scrollBooks(-1,'trendingContainer')">&#10094;</button>
        
                    <div class="container" id="trendingContainer">
                        <a href="pdfviewer.jsp?file=PDFs/samplePDF.pdf">
                        <div class="container-item">
                            <img src="Images/RDPD.jpg" alt="">
                            <h4>Rich Dad Poor Dad</h4>
                            <p>Robert Kiyosaki & Sharon Letcher</p>
                        </div></a>
        
                        <div class="container-item">
                            <img src="Images/ALL.jpg" alt="">
                            <h4>A Little Life</h4>
                            <p>Hanya Yanagihara</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/TDOAYG.jpg" alt="">
                            <h4>The Diary of a Young Girl</h4>
                            <p>Anne Frank</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/TAOBA.jpg" alt="">
                            <h4>The Art of Being Alone</h4>
                            <p>Renuka Gavrani</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/TFIOS.jpg" alt="">
                            <h4>The Fault in Our Stars</h4>
                            <p>John Green</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/TLOTR.jpg" alt="">
                            <h4>The Lord of the Rings</h4>
                            <p>J. R. R. Tolkien</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
        
                        <div class="container-item">
                            <img src="Images/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
                    </div>
        
                    <button class="scroll-btn right" onclick="scrollBooks(1,'trendingContainer')">&#10095;</button>
                </div>
                <!-- More Button -->
                <div class="more-link">
                    <a href="all-books.html">More &raquo;</a>
                  </div>
            </div>


            <!-- Slider 2nd -->
            <div class="business-book-container">
                <div class="container-heading">
                    <h3>Business Specific Books</h3>
                </div>
        
                <div class="scroll-wrapper">
                    <button class="scroll-btn left" onclick="scrollBooks(-1,'businessContainer')">&#10094;</button>
        
                    <div class="container" id="businessContainer">
                        <a href="pdfviewer.html?file=/PDFs\samplePDF.pdf">
                        <div class="container-item">
                            <img src="books-img/RDPD.jpg" alt="">
                            <h4>Rich Dad Poor Dad</h4>
                            <p>Robert Kiyosaki & Sharon Letcher</p>
                        </div></a>
        
                        <div class="container-item">
                            <img src="books-img/ALL.jpg" alt="">
                            <h4>A Little Life</h4>
                            <p>Hanya Yanagihara</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TDOAYG.jpg" alt="">
                            <h4>The Diary of a Young Girl</h4>
                            <p>Anne Frank</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TAOBA.jpg" alt="">
                            <h4>The Art of Being Alone</h4>
                            <p>Renuka Gavrani</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TFIOS.jpg" alt="">
                            <h4>The Fault in Our Stars</h4>
                            <p>John Green</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TLOTR.jpg" alt="">
                            <h4>The Lord of the Rings</h4>
                            <p>J. R. R. Tolkien</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
                    </div>
        
                    <button class="scroll-btn right" onclick="scrollBooks(1,'businessContainer')">&#10095;</button>
                </div>
                <!-- More Button -->
                <div class="more-link">
                    <a href="all-books.html">More &raquo;</a>
                  </div>
            </div>

            <!-- Slider 3rd -->
            <div class="education-book-container">
                <div class="container-heading">
                    <h3>Educational Books</h3>
                </div>
        
                <div class="scroll-wrapper">
                    <button class="scroll-btn left" onclick="scrollBooks(-1,'educationContainer')">&#10094;</button>
        
                    <div class="container" id="educationContainer">
                        <a href="pdfviewer.html?file=/PDFs\samplePDF.pdf">
                        <div class="container-item">
                            <img src="books-img/RDPD.jpg" alt="">
                            <h4>Rich Dad Poor Dad</h4>
                            <p>Robert Kiyosaki & Sharon Letcher</p>
                        </div></a>
        
                        <div class="container-item">
                            <img src="books-img/ALL.jpg" alt="">
                            <h4>A Little Life</h4>
                            <p>Hanya Yanagihara</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TDOAYG.jpg" alt="">
                            <h4>The Diary of a Young Girl</h4>
                            <p>Anne Frank</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TAOBA.jpg" alt="">
                            <h4>The Art of Being Alone</h4>
                            <p>Renuka Gavrani</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TFIOS.jpg" alt="">
                            <h4>The Fault in Our Stars</h4>
                            <p>John Green</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/TLOTR.jpg" alt="">
                            <h4>The Lord of the Rings</h4>
                            <p>J. R. R. Tolkien</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
        
                        <div class="container-item">
                            <img src="books-img/HGL.jpg" alt="">
                            <h4>Heal. Grow. Love.</h4>
                            <p>Pierre A. Jeanty</p>
                        </div>
                    </div>
        
                    <button class="scroll-btn right" onclick="scrollBooks(1,'educationContainer')">&#10095;</button>
                </div>
                <!-- More Button -->
                <div class="more-link">
                    <a href="all-books.html">More &raquo;</a>
                  </div>
            </div>


        </div>
	</div>
	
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