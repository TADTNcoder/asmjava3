package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DepartmentDAO;
import model.Department;

/**
 * Servlet implementation class DepartmentServlet
 */
@WebServlet("/department")
public class DepartmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DepartmentDAO dao = new DepartmentDAO();

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DepartmentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");
		String action = req.getParameter("action");
        String mode = req.getParameter("mode");
        if (mode == null) mode = "prepared";

        switch (action == null ? "list" : action) {
            case "new":
                req.setAttribute("mode", mode);
                req.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(req, resp);
                break;
            case "edit":
                String id = req.getParameter("id");
                Department dept = getById(id, mode);
                req.setAttribute("dept", dept);
                req.setAttribute("mode", mode);
                req.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(req, resp);
                break;
            case "delete":
                String delId = req.getParameter("id");
                int rows = delete(delId, mode);
                req.setAttribute("message", rows > 0 ? "Xóa thành công!" : "Xóa thất bại!");
                req.getRequestDispatcher("/WEB-INF/views/message.jsp").forward(req, resp);
                break;
            default:
                List<Department> list = getAll(mode);
                req.setAttribute("departments", list);
                req.setAttribute("mode", mode);
                req.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(req, resp);
        }

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");
		 String action = req.getParameter("action");
	        String mode = req.getParameter("mode");
	        if (mode == null) mode = "prepared";

	        Department d = new Department(
	                req.getParameter("id"),
	                req.getParameter("name"),
	                req.getParameter("description")
	        );

	        int rows = 0;
	        if ("insert".equals(action)) {
	            rows = insert(d, mode);
	        } else if ("update".equals(action)) {
	            rows = update(d, mode);
	        }

	        req.setAttribute("message", rows > 0 ? "Thao tác thành công!" : "Thao tác thất bại!");
	        req.getRequestDispatcher("/WEB-INF/views/message.jsp").forward(req, resp);
	    }

	    private List<Department> getAll(String mode) {
	        switch (mode) {
	            case "statement": return dao.selectAllUsingStatement();
	            case "callable": return dao.selectAllUsingCallable();
	            default: return dao.selectAllUsingStatement(); // fallback
	        }
	    }

	    private Department getById(String id, String mode) {
	        switch (mode) {
	            case "callable": return dao.selectByIdUsingCallable(id);
	            default: return dao.selectByIdUsingPrepared(id);
	        }
	    }

	    private int insert(Department d, String mode) {
	        switch (mode) {
	            case "callable": return dao.insertUsingCallable(d);
	            default: return dao.insertUsingPrepared(d);
	        }
	    }

	    private int update(Department d, String mode) {
	        switch (mode) {
	            case "callable": return dao.updateUsingCallable(d);
	            default: return dao.updateUsingPrepared(d);
	        }
	    }

	    private int delete(String id, String mode) {
	        switch (mode) {
	            case "callable": return dao.deleteUsingCallable(id);
	            default: return dao.deleteUsingPrepared(id);
	        }

	}

}
