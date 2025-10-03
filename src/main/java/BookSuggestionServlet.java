
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.net.*;
import java.util.*;

@WebServlet("/BookSuggestionServlet")
public class BookSuggestionServlet extends HttpServlet{
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		StringBuilder content = new StringBuilder();
	    	String[] keywords = {"history", "science", "novel", "fantasy", "technology", "education", "travel"};
			String randomKeyword = keywords[new Random().nextInt(keywords.length)];
			String encodedQuery = URLEncoder.encode(randomKeyword, "UTF-8");
	
			String apiUrl = "https://www.googleapis.com/books/v1/volumes?q=" + encodedQuery;
	
		    URL url = new URL(apiUrl);
		    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
		    conn.setRequestMethod("GET");
	
		    BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
		    String inputLine;
		    
	
		    while ((inputLine = in.readLine()) != null) {
		        content.append(inputLine);
		    }
		    in.close();
		    conn.disconnect();

	    request.setAttribute("apiResponse", content.toString());
	    request.getRequestDispatcher("books2.jsp").forward(request, response);
	}
}
