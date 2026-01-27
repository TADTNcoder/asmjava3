package servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.apache.commons.beanutils.BeanUtils;

import dao.DepartmentDAO;
import dao.DepartmentDAOImpl;
import dao.EmployeeDAO;
import dao.EmployeeDAOImpl;
import model.Employee;

@WebServlet({
    "/employee/index", "/employee/edit/*",
    "/employee/create", "/employee/update",
    "/employee/delete", "/employee/reset"
})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 10 * 1024 * 1024,
    maxRequestSize = 50 * 1024 * 1024
)
public class EmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        Employee form = new Employee();
        try {
            BeanUtils.populate(form, req.getParameterMap());
        } catch (Exception e) {
            req.setAttribute("message", "❌ Lỗi xử lý dữ liệu form!");
        }

        EmployeeDAO dao = new EmployeeDAOImpl();
        DepartmentDAO ddao = new DepartmentDAOImpl();
        String path = req.getServletPath();

        try {
            // ---------------------- EDIT ----------------------
            if (path.contains("edit")) {
                String id = req.getPathInfo() != null ? req.getPathInfo().substring(1) : "";
                if (!id.isEmpty()) {
                    form = dao.findById(id);
                }

            // ---------------------- CREATE / UPDATE ----------------------
            } else if (path.contains("create") || path.contains("update")) {

                // ✅ xử lý upload file ảnh nếu có
                Part photoPart = req.getPart("photo");
                if (photoPart != null && photoPart.getSize() > 0) {
                    String filename = Paths.get(photoPart.getSubmittedFileName()).getFileName().toString();
                    String uploadPath = req.getServletContext().getRealPath("/uploads/");
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdirs();
                    photoPart.write(uploadPath + "/" + filename);
                    form.setPhoto(filename);
                }

                if (path.contains("create")) {
                    dao.create(form);
                    req.setAttribute("message", "✅ Thêm mới thành công!");
                    form = new Employee(); // reset form
                } else {
                    dao.update(form);
                    req.setAttribute("message", "✅ Cập nhật thành công!");
                }

            // ---------------------- DELETE ----------------------
            } else if (path.contains("delete")) {
                if (form.getId() != null && !form.getId().isEmpty()) {
                    dao.deleteById(form.getId());
                    req.setAttribute("message", "✅ Xóa thành công!");
                } else {
                    req.setAttribute("message", "⚠️ Vui lòng chọn nhân viên để xóa!");
                }
                form = new Employee();

            // ---------------------- RESET / INDEX ----------------------
            } else {
                form = new Employee(); // reset form
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "❌ Lỗi thao tác: " + e.getMessage());
        }

        // Gửi dữ liệu sang JSP
        req.setAttribute("item", form);
        req.setAttribute("list", dao.findAll());
        req.setAttribute("departments", ddao.findAll());

        req.getRequestDispatcher("/WEB-INF/employee.jsp").forward(req, resp);
    }
}
