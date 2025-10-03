
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.net.*;
import java.util.*;

@WebServlet("/BookSearchServlet")
public class BookSeachServlet  extends HttpServlet{
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String query = request.getParameter("query");
	    String encodedQuery = URLEncoder.encode(query, "UTF-8");  // Encode special characters

	    String apiUrl = "https://www.googleapis.com/books/v1/volumes?q=" + encodedQuery;

	    URL url = new URL(apiUrl);
	    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
	    conn.setRequestMethod("GET");

	    BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
	    String inputLine;
	    StringBuilder content = new StringBuilder();

	    while ((inputLine = in.readLine()) != null) {
	        content.append(inputLine);
	    }

	    in.close();
	    conn.disconnect();

	    request.setAttribute("apiResponse", content.toString());
	    request.getRequestDispatcher("books2.jsp").forward(request, response);
	}
}
