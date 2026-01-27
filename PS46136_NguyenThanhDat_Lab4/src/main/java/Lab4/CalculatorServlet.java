package Lab4;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/calculate/add", "/calculate/sub"})
public class CalculatorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("message", "Nhập số và chọn phép tính");
        request.getRequestDispatcher("/Calculator.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String a = request.getParameter("a");
        String b = request.getParameter("b");
        String path = request.getServletPath();

        try {
            double x = Double.parseDouble(a);
            double y = Double.parseDouble(b);
            double c;

            if (path.endsWith("/add")) {
                c = x + y;
                request.setAttribute("message", a + " + " + b + " = " + c);
            } else {
                c = x - y;
                request.setAttribute("message", a + " - " + b + " = " + c);
            }
        } catch (Exception ex) {
            request.setAttribute("message", "Vui lòng nhập số hợp lệ cho a và b!");
        }

        request.getRequestDispatcher("/Calculator.jsp").forward(request, response);
    }
}
