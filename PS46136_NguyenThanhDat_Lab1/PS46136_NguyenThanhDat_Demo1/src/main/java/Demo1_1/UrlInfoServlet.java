package Demo1_1;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/urlinfo")
public class UrlInfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        out.println("<html><body>");
        out.println("<h2>Thông tin URL</h2>");
        out.println("URL: " + request.getRequestURL() + "<br>");
        out.println("URI: " + request.getRequestURI() + "<br>");
        out.println("QueryString: " + request.getQueryString() + "<br>");
        out.println("ServletPath: " + request.getServletPath() + "<br>");
        out.println("ContextPath: " + request.getContextPath() + "<br>");
        out.println("PathInfo: " + request.getPathInfo() + "<br>");
        out.println("Method: " + request.getMethod() + "<br>");
        out.println("</body></html>");
    }
}
