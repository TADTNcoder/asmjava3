package Lab2;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class FormServlet
 */
@WebServlet("/form2/update")
public class FormServlet2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FormServlet2() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    
    public class User {
        private String fullname;
        private boolean gender;
        private String country;

        public String getFullname() {
            return fullname;
        }

        public void setFullname(String fullname) {
            this.fullname = fullname;
        }

        public boolean isGender() {
            return gender;
        }

        public void setGender(boolean gender) {
            this.gender = gender;
        }

        
        public String getCountry() {
            return country;
        }

        public void setCountry(String country) {
            this.country = country;
        }
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		User Teo = new User();
		Teo.setFullname("Nguyễn Văn Tèo");
		Teo.setGender(true);
		Teo.setCountry("VN");
		request.setAttribute("user", Teo);
		request.setAttribute("editable", true);
		request.getRequestDispatcher("/form.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    String fullname = request.getParameter("fullname");
	    String genderParam = request.getParameter("gender");
	    String country = request.getParameter("country");

	    boolean gender = "Male".equalsIgnoreCase(genderParam) || "true".equalsIgnoreCase(genderParam);

	    User user = new User();
	    user.setFullname(fullname);
	    user.setGender(gender);
	    user.setCountry(country);

	    request.setAttribute("user", user);

	    request.getRequestDispatcher("/form2.jsp").forward(request, response);
	}


}
