package Lab4;

import java.io.IOException;
import java.util.Arrays;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setAttribute("message", "Enter you information!!");
		request.getRequestDispatcher("/Register.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username = request.getParameter("username");
		String password = request.getParameter("password");
	    String gender = request.getParameter("gender");
	    boolean married = request.getParameter("married") != null;
	    String country = request.getParameter("country");
	    String[] hobbies= request.getParameterValues("hobbies");
	    String note = request.getParameter("note");

	    request.setAttribute("username", username);
	    request.setAttribute("gender", gender);
	    request.setAttribute("married", married);
	    request.setAttribute("country", country);
	    request.setAttribute("hobbies", hobbies);
	    request.setAttribute("note", note);
	    
	    System.out.println("== FORM REGISTER ==");
	    System.out.println("username=" + username);
	    System.out.println("password=" + password);
	    System.out.println("gender=" + gender);
	    System.out.println("married=" + married);
	    System.out.println("country=" + country);
	    System.out.println("hobbies=" + (hobbies == null ? "[]" : Arrays.toString(hobbies)));
	    System.out.println("notes=" + note);
	    
	    String mess = String.format(
	    				  "Tên Đăng Nhập: " + username + "\n"
	    	            + "Giới Tính: " + gender + "\n"
	    	            + "Đã Kết Hôn: " + (married ? "Có" : "Chưa") + "\n"
	    	            + "Quốc Tịch: " + country + "\n"
	    	            + "Sở Thích: " + (hobbies == null ? "Không chọn" : String.join(", ", hobbies)) + "\n"
	    	            + "Chú Thích: " + (note == null ? "" : note)
	        );
	        request.setAttribute("message", mess);
	    request.getRequestDispatcher("/Register.jsp").forward(request, response);
	}

}
