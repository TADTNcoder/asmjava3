package Demo1_1;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet({"/crud/create", "/crud/update", "/crud/delete", "/crud/edit/2024"})
public class CrudServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String uri = request.getRequestURI();
        
        out.println("<html><body>");
        if (uri.endsWith("create")) {
            out.println("Chức năng: Tạo mới");
        } else if (uri.endsWith("update")) {
            out.println("Chức năng: Cập nhật");
        } else if (uri.endsWith("delete")) {
            out.println("Chức năng: Xóa");
        } else if (uri.endsWith("2024")) {
            out.println("Chức năng: Chỉnh sửa ID = 2024");
        }
        out.println("</body></html>");
    }
}
