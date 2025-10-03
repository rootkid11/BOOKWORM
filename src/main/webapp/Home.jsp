<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- BooksStall Website Home Page type: HTML -->
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>BooksStall</title>
    <link rel="icon" type="image/png" href="Images/books.png">
    <link rel="stylesheet" href="Home.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Pacifico&display=swap" rel="stylesheet">
    <style>

    </style>
</head>

<body>
    <!-- Header Section -->
    <%@ include file="Header.html"%>
    
    <!-- Slider Section -->
    <div class="slider">
        <div class="slides">
            <div class="slide"><img src="Images/image1.jpg" alt="Image 1"></div>
            <div class="slide"><img src="Images/image2.jpg" alt="Image 2"></div>
            <div class="slide"><img src="Images/image3.jpg" alt="Image 3"></div>
        </div>
        <button class="prev">&#10094;</button>
        <button class="next">&#10095;</button>
        <div class="dots">
            <span class="dot" data-index="0"></span>
            <span class="dot" data-index="1"></span>
            <span class="dot" data-index="2"></span>
        </div>
    </div>

    <!-- Girl Image Section -->
    <div class="bookAwareness">
        <div class="girlImg"><img src="Images/Girl_Image.png" alt=""></div>
        <div class="thought">
            <p>"A book is a dream you hold in your hands — every page you turn takes you closer to a world crafted just
                for you."</p>
        </div>

    </div>

    <!-- Book Slider -->
    <div class="trending-book-container">
        <div class="container-heading">
            <h3>Trending Books</h3>
        </div>

        <div class="scroll-wrapper">
            <button class="scroll-btn left" onclick="scrollBooks(-1)">&#10094;</button>

            <div class="container" id="bookScrollContainer">
                <a href="pdfviewer.jsp?file=PDFs/samplePDF.pdf">
	                <div class="container-item">
	                    <img src="Images/RDPD.jpg" alt="">
	                    <h4>Rich Dad Poor Dad</h4>
	                    <p>Robert Kiyosaki & Sharon Letcher</p>
	                </div>
                </a>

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

            <button class="scroll-btn right" onclick="scrollBooks(1)">&#10095;</button>
        </div>
        <!-- More Button -->
        <div class="more-link">
            <a href="all-books.html">More &raquo;</a>
          </div>
          

    </div>

    <!-- Footer -->
    <footer class="site-footer">
        <div class="footer-content">
            <div class="footer-section logo">
                <h2>BooksStall</h2>
                <p>Read. Learn. Grow.</p>
            </div>

            <div class="footer-section links">
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#">Home</a></li>
                    <li><a href="#">Books</a></li>
                    <li><a href="#">Categories</a></li>
                    <li><a href="#">About Us</a></li>
                    <li><a href="#">Contact</a></li>
                </ul>
            </div>

            <div class="footer-section contact">
                <h3>Contact Us</h3>
                <p>Email: support@booksstall.com</p>
                <p>Phone: +91 12345 67890</p>
            </div>

            <div class="footer-section social">
                <h3>Follow Us</h3>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-youtube"></i></a>
                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <p>&copy; 2025 BooksStall. All rights reserved.</p>
        </div>
    </footer>



    <!-- Java Script -->
    <script>
        let currentIndex = 0;
        const slides = document.querySelector('.slides');
        const dots = document.querySelectorAll('.dot');
        const totalSlides = dots.length;

        function showSlide(index) {
            slides.style.transform = `translateX(-${index * 100}%)`;
            dots.forEach(dot => dot.classList.remove('active'));
            dots[index].classList.add('active');
            currentIndex = index;
        }

        document.querySelector('.next').onclick = () => {
            let nextIndex = (currentIndex + 1) % totalSlides;
            showSlide(nextIndex);
        };

        document.querySelector('.prev').onclick = () => {
            let prevIndex = (currentIndex - 1 + totalSlides) % totalSlides;
            showSlide(prevIndex);
        };

        dots.forEach(dot => {
            dot.onclick = () => showSlide(parseInt(dot.dataset.index));
        });

        // Auto-slide every 5 seconds
        setInterval(() => {
            let nextIndex = (currentIndex + 1) % totalSlides;
            showSlide(nextIndex);
        }, 5000);

        // Initialize
        showSlide(0);

        function scrollBooks(direction) {
            const container = document.getElementById("bookScrollContainer");
            const scrollAmount = 250; // Amount to scroll (adjust as needed)
            container.scrollBy({
                left: direction * scrollAmount,
                behavior: 'smooth'
            });
        }
    </script>


</body>

</html>