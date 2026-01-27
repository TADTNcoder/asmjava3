package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;

import dao.DepartmentDAO;
import dao.DepartmentDAOImpl;
import model.Department;

/**
 * Servlet implementation class DepartmentServlet
 */
@WebServlet({
    "/department/index",
    "/department/edit/*",
    "/department/create",
    "/department/update",
    "/department/delete",
    "/department/reset"
})
public class DepartmentServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");
		Department form = new Department();
        try {
            BeanUtils.populate(form, req.getParameterMap());
        } catch (Exception e) {
            req.setAttribute("message", "❌ Lỗi xử lý dữ liệu!");
        }

        DepartmentDAO dao = new DepartmentDAOImpl();
        String path = req.getServletPath();

        try {
            if (path.contains("edit")) {
                String id = req.getPathInfo().substring(1);
                form = dao.findById(id);
            } else if (path.contains("create")) {
                dao.create(form);
                form = new Department();
                req.setAttribute("message", "✅ Thêm mới thành công!");
            } else if (path.contains("update")) {
                dao.update(form);
                req.setAttribute("message", "✅ Cập nhật thành công!");
            } else if (path.contains("delete")) {
                dao.deleteById(form.getId());
                form = new Department();
                req.setAttribute("message", "✅ Xóa thành công!");
            } else {
                form = new Department();
            }
        } catch (Exception e) {
            req.setAttribute("message", "❌ Thao tác thất bại!");
        }

        req.setAttribute("item", form);
        req.setAttribute("list", dao.findAll());
        req.getRequestDispatcher("/WEB-INF/index.jsp").forward(req, resp);
    }
}