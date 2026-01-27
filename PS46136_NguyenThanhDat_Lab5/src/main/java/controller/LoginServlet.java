package controller;

import java.io.IOException;
import java.util.Base64;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		Cookie[] cookies = req.getCookies();
		if(cookies != null) {
		for(Cookie cookie: cookies) {
		if(cookie.getName().equals("user")) {
		String encoded = cookie.getValue();
		byte[] bytes = Base64.getDecoder().decode(encoded);
		String[] userInfo = new String(bytes).split(",");
		req.setAttribute("username", userInfo[0]);
		req.setAttribute("password", userInfo[1]);
		
		}
		}
		}
		req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);


	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		String remember = req.getParameter("remember-me");
		if(username.equalsIgnoreCase("FPT") && password.equals("poly")) {
		req.setAttribute("message", "Login successfully!");
		req.getSession().setAttribute("username", username); // session
		if(remember != null) {
		byte[] bytes = (username+","+password).getBytes();
		String userInfo = Base64.getEncoder().encodeToString(bytes);
		Cookie cookie = new Cookie("user", userInfo);
		cookie.setMaxAge(30*24*60*60); // hiệu lực 30 ngày
		cookie.setPath("/"); // hiệu lực toàn ứng dụng
		// Gửi về trình duyệt
		resp.addCookie(cookie); // cookie
		}
		} else {
		req.setAttribute("message", "Invalid login info!");
		}
		req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
	}

}
