<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PDf Viewer</title>
<style type="text/css">
body {
    margin: 0px;
    padding: 0px;
    background-color: #DCD7C9;
}
.middleSection{
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
    margin: 15px;
}

iframe{
    background: white;
    border: solid 2px #2C3930;
    border-radius: 10px;
    width: 90%;
    height: 90vh;
}
</style>
</head>
<body>
	<%@ include file="Header.html" %>
	<!-- iframe Section: PDF Viewer -->
    <div class="middleSection">
        <iframe id="pdfViewer" src="" type="application/pdf"></iframe>
    </div>
	<%@ include file="Footer.html" %>
	<script>
        // Get the ?file= query param from URL
        const params = new URLSearchParams(window.location.search);
        const file = params.get('file');
    
        if (file) {
          document.getElementById('pdfViewer').src = file;
        } else {
          alert("No PDF specified.");
        }
      </script>
</body>
</html>