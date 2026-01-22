

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Reservation_update_confirm_Servlet
 */
@WebServlet("/Reservation_update_confirm_Servlet")
public class Reservation_update_confirm_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Reservation_update_confirm_Servlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		 request.setCharacterEncoding("UTF-8");

	        // パラメータ取得
	        request.setAttribute("id", request.getParameter("id"));
	        request.setAttribute("date", request.getParameter("date"));
	        request.setAttribute("time", request.getParameter("time"));
	        request.setAttribute("content", request.getParameter("content"));
	        request.setAttribute("contentText", request.getParameter("contentText"));
	        request.setAttribute("trolley", request.getParameter("trolley"));

	        // 確認画面へ
	        RequestDispatcher rd =
	            request.getRequestDispatcher("reservation_update_confirm.jsp");
	        rd.forward(request, response);
	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
