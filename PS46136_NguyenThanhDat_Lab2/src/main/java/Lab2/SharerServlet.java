package Lab2;

import java.io.IOException;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SharerServlet
 */
@WebServlet("/SharerServlet")
public class SharerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SharerServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setAttribute("mess", "Wellcome to FPT POLYTECHNIC");
		request.setAttribute("hovaten", "Nguyễn Thành Đạt ");
		request.setAttribute("mssv", "PS46136");
		request.setAttribute("now", new Date());
		Map<String, Object> map = new HashMap<>();
		map.put("fullname", "Nguyễn Thành Đạt");
		map.put("gender", "Male");
		map.put("country", "Việt Nam");
		request.setAttribute("user", map);
		request.getRequestDispatcher("/page.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
