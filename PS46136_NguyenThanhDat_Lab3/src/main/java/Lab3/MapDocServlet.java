package Lab3;

import java.io.IOException;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class MapPriceDate
 */
@WebServlet("/MapDoc")
public class MapDocServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MapDocServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 Map<String, Object> map = new HashMap<>();
	        map.put("title", "Ragasa giảm dưới cấp siêu bão, cách Quảng Ninh 570 km");
	        map.put("content",
	                "Trưa nay, khi tiến gần bán đảo Lôi Châu (Trung Quốc), Ragasa giảm xuống cấp 15 và không còn là siêu bão, "
	              + "dự báo vào vịnh Bắc Bộ đêm nay với sức gió cấp 10-11.\n"
	              + "Trung tâm Dự báo Khí tượng Thủy văn quốc gia cho biết lúc 10h, bão cách Móng Cái (Quảng Ninh) khoảng 570 km về phía đông, "
	              + "sức gió mạnh nhất 183 km/h, cấp 15, giật trên cấp 17 và đang theo hướng tây tây bắc với tốc độ 20 km/h. "
	              + "Như vậy trong 6 giờ qua, bão đã giảm một cấp và còn giảm tiếp do ma sát với đất liền và chịu tác động từ khối không khí khô từ phía bắc tràn xuống.\n"
	              + "Sau khi vượt qua bán đảo Lôi Châu vào vịnh Bắc Bộ đêm nay, đến 10h ngày mai bão trên ven biển Quảng Ninh - Hải Phòng, sức gió mạnh nhất cấp 10, giật tăng hai cấp. "
	              + "Tâm bão sau đó đổ bộ Quảng Ninh với sức gió cấp 8-9, tiến sâu vào Đông Bắc Bộ suy yếu thành áp thấp nhiệt đới.\n"
	              + "Đài khí tượng Nhật Bản cho biết bão đang mạnh 180 km/h, khi áp sát Móng Cái giảm hơn một nửa còn 72 km/h, cấp 8. "
	              + "Đài Hong Kong cho rằng khi đến đất liền Việt Nam bão vẫn ở khoảng 110 km/h, cấp 11.");

	        request.setAttribute("item", map);
	        request.getRequestDispatcher("/MapDoc.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
