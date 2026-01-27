package Lab3;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SelectBoxServlet
 */
@WebServlet("/SelectBoxServlet")
public class SelectBoxServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	 public static class Country {
	        private String id;
	        private String name;
	        public Country(String id, String name) { this.id = id; this.name = name; }
	        public String getId() { return id; }
	        public String getName() { return name; }
	    }
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SelectBoxServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		List<Country> list = List.of( 
				new Country("VN", "Việt Nam"), 
				new Country("US", "United States"), 
				new Country("CN", "China") ); 
		request.setAttribute("countries", list); 
		request.getRequestDispatcher("/SelectBox.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
