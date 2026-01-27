package Lab4;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 * Servlet implementation class UploadServlet
 */
@MultipartConfig()
@WebServlet("/upload")
public class UploadServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UploadServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.getRequestDispatcher("/upload.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 Part photo = request.getPart("photo");
		    if (photo == null || photo.getSize() == 0) {
		      request.setAttribute("message", "Chưa chọn file!");
		      request.getRequestDispatcher("/upload.jsp").forward(request, response);
		      return;
		    }
		    
	        String fileName = Paths.get(photo.getSubmittedFileName()).getFileName().toString();



	        String uploadDir = request.getServletContext().getRealPath("/static/files");
	        File dir = new File(uploadDir);
	        if (!dir.exists()) dir.mkdirs();

	        // Ghi file
	        File dest = new File(dir, fileName);
	        photo.write(dest.getAbsolutePath());

	        // Đường dẫn public để hiển thị
	        String fileUrl = request.getContextPath() + "/static/files/" + fileName;

	        // Log ra console cho đúng yêu cầu lab
	        System.out.println("== UPLOAD ==");
	        System.out.println("saved: " + dest.getAbsolutePath());

	        request.setAttribute("message", "Upload thành công: " + fileName);
	        request.setAttribute("fileUrl", fileUrl);
	        request.getRequestDispatcher("/upload.jsp").forward(request, response);
	}

}
