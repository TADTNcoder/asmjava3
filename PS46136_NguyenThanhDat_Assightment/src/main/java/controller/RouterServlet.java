package controller;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.*;

@WebServlet(urlPatterns = {"/app/*"})
public class RouterServlet extends HttpServlet {

    // ====== GET ======
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = safePath(req);
        switch (path) {
            // Public pages
            case "/home":
                req.setAttribute("homeNews", mockHomeNews());
                forward(req, resp, "/WEB-INF/views/public/home.jsp");
                break;

            case "/category":
                // demo: nếu có ?cid=... thì set kèm tên danh mục
                int cid = parseInt(req.getParameter("cid"), 1);
                req.setAttribute("categoryId", cid);
                req.setAttribute("categoryName", "Danh mục #" + cid);
                req.setAttribute("listByCat", mockCategoryNews(cid));
                forward(req, resp, "/WEB-INF/views/public/category.jsp");
                break;

            case "/detail":
                long id = parseLong(req.getParameter("id"), 1L);
                req.setAttribute("itemId", id);
                req.setAttribute("itemTitle", "Tiêu đề bài #" + id);
                req.setAttribute("itemContent", "Đây là nội dung chi tiết demo cho bài #" + id + " (mock).");
                req.setAttribute("itemView", new Random().nextInt(5000) + 100);
                req.setAttribute("itemPostedAt", LocalDateTime.now().minusDays(1));
                forward(req, resp, "/WEB-INF/views/public/detail.jsp");
                break;

            // Auth
            case "/login":
                forward(req, resp, "/WEB-INF/views/auth/login.jsp");
                break;

            case "/logout":
                req.getSession().invalidate();
                redirect(req, resp, "/app/home");
                break;

            case "/admin":
            case "/admin/news":
                forward(req, resp, "/WEB-INF/views/admin/news.jsp");
                break;

            case "/admin/categories":
                forward(req, resp, "/WEB-INF/views/admin/categories.jsp");
                break;

            case "/admin/users":
                forward(req, resp, "/WEB-INF/views/admin/users.jsp");
                break;

            case "/admin/newsletter":
                forward(req, resp, "/WEB-INF/views/admin/newsletter.jsp");
                break;

            default:

                redirect(req, resp, "/app/home");
        }
    }

    // ====== POST ======
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = safePath(req);
        switch (path) {
            case "/login":
                handleLogin(req, resp);
                break;
            default:
                doGet(req, resp);
        }
    }

    // ====== Login ======
    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String u = nvl(req.getParameter("username"));
        String p = nvl(req.getParameter("password"));

        // Tài khoản demo:
        // - admin/admin  => role=ADMIN
        // - reporter/123 => role=REPORTER
        if ("admin".equals(u) && "admin".equals(p)) {
            req.getSession().setAttribute("user", u);
            req.getSession().setAttribute("role", "ADMIN");
            redirect(req, resp, "/app/admin");
            return;
        }
        if ("reporter".equals(u) && "123".equals(p)) {
            req.getSession().setAttribute("user", u);
            req.getSession().setAttribute("role", "REPORTER");
            redirect(req, resp, "/app/admin/news");
            return;
        }

        // Sai thông tin
        req.setAttribute("error", "Sai username hoặc password (demo: admin/admin, reporter/123).");
        forward(req, resp, "/WEB-INF/views/auth/login.jsp");
    }

    // ====== Mock data helpers ======
    private List<Map<String, Object>> mockHomeNews() {
        List<Map<String, Object>> list = new ArrayList<>();
        for (int i = 1; i <= 6; i++) {
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("id", i);
            row.put("title", "Tiêu đề bài Home " + i);
            row.put("postedAt", LocalDateTime.now().minusDays(i));
            list.add(row);
        }
        return list;
    }

    private List<Map<String, Object>> mockCategoryNews(int cid) {
        List<Map<String, Object>> list = new ArrayList<>();
        for (int i = 1; i <= 9; i++) {
            Map<String, Object> row = new LinkedHashMap<>();
            long id = cid * 100 + i;
            row.put("id", id);
            row.put("title", "Bài thuộc danh mục " + cid + " - " + i);
            row.put("views", new Random().nextInt(2000) + 50);
            list.add(row);
        }
        return list;
    }

    // ====== Utils ======
    private void forward(HttpServletRequest req, HttpServletResponse resp, String view)
            throws ServletException, IOException {
        req.getRequestDispatcher(view).forward(req, resp);
    }

    private void redirect(HttpServletRequest req, HttpServletResponse resp, String path) throws IOException {
        String ctx = req.getContextPath();
        if (!path.startsWith("/")) path = "/" + path;
        resp.sendRedirect(ctx + path);
    }

    private String safePath(HttpServletRequest req) {
        String path = req.getPathInfo();
        if (path == null || path.isEmpty() || "/".equals(path)) return "/home";
        return path;
        // ví dụ: /app/home  -> /home
    }

    private int parseInt(String s, int def) { try { return Integer.parseInt(s); } catch (Exception e) { return def; } }
    private long parseLong(String s, long def) { try { return Long.parseLong(s); } catch (Exception e) { return def; } }
    private String nvl(String s) { return s == null ? "" : s.trim(); }
}

