package controller;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.beanutils.BeanUtils;
import org.apache.commons.beanutils.converters.DateConverter;
import org.apache.commons.beanutils.converters.DateTimeConverter;

import bean.Staff;

/**
 * Servlet implementation class StaffController
 */
@WebServlet("/save")
public class StaffController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public StaffController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher("/WEB-INF/form.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setCharacterEncoding("UTF-8");
		Staff bean = new Staff();
		try {
		DateTimeConverter dtc = new DateConverter(new Date());
		dtc.setPattern("MM/dd/yyyy");
		org.apache.commons.beanutils.ConvertUtils.register(dtc, Date.class);


		BeanUtils.populate(bean, request.getParameterMap());
		// debug: in console
		System.out.println("fullname=" + bean.getFullname());
		System.out.println("birthday=" + bean.getBirthday());
		System.out.println("gender=" + bean.isGender());
		System.out.println("hobbies=" + (bean.getHobbies()!=null?String.join(",", bean.getHobbies()):"none"));
		System.out.println("country=" + bean.getCountry());
		System.out.println("salary=" + bean.getSalary());


		request.setAttribute("staff", bean);
		} catch (Exception e) {
		e.printStackTrace();
		request.setAttribute("error", e.getMessage());
		}
		request.getRequestDispatcher("/WEB-INF/result.jsp").forward(request, response);
	}

}
