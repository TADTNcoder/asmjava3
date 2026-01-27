package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class HomeServlet
 */
@WebServlet({"/home/index", "/home/about", "/home/contact"})
public class HomeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 @Override
	 protected void service(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {
	        String uri = req.getRequestURI();
	        if (uri.contains("index")) {
	            req.setAttribute("view", "/WEB-INF/home/index.jsp");
	        } else if (uri.contains("about")) {
	            req.setAttribute("view", "/WEB-INF/home/about.jsp");
	        } else if (uri.contains("contact")) {
	            req.setAttribute("view", "/WEB-INF/home/contact.jsp");
	        }
	        req.getRequestDispatcher("/WEB-INF/layout.jsp").forward(req, resp);
	    }



}
