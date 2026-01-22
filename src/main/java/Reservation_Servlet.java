

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class Reservation_Servlet
 */
@WebServlet("/Reservation_Servlet")
public class Reservation_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Reservation_Servlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		 request.setCharacterEncoding("UTF8");

		    String strDate = request.getParameter("reservation-date");
		    String strTime = request.getParameter("reservation-time");
		    String strContent = request.getParameter("content");
		    String contentText = request.getParameter("content_text");
		    String strTrolley = request.getParameter("trolley");
		    String strBtn = request.getParameter("btn");

		    if ("back".equals(strBtn)) {
		        response.sendRedirect("/sakuhin2025/reservation.jsp");
		        return;
		    }

		    Connection con = null;
		    PreparedStatement prst = null;
		    ResultSet rs = null;

		    try {
		        /* =====================
		           セッション確認
		           ===================== */
		        HttpSession session = request.getSession(false);
		        if (session == null || session.getAttribute("userId") == null) {
		            response.sendRedirect("login.jsp");
		            return;
		        }

		        String userId = (String) session.getAttribute("userId");

		        Class.forName("com.mysql.cj.jdbc.Driver");
		        con = DriverManager.getConnection(URL, USER, PASS);

		        /* =====================
		           ① 重複チェック
		           ===================== */
		        String checkSql =
		            "SELECT COUNT(*) FROM reservations WHERE reservation_date=? AND reservation_time=?";
		        prst = con.prepareStatement(checkSql);
		        prst.setString(1, strDate);
		        prst.setString(2, strTime);

		        rs = prst.executeQuery();
		        rs.next();

		        if (rs.getInt(1) > 0) {
		            request.setAttribute("error", "その日時はすでに予約されています。");
		            RequestDispatcher rd =
		                request.getRequestDispatcher("reservation.jsp");
		            rd.forward(request, response);
		            return;
		        }

		        /* =====================
		           ② INSERT
		           ===================== */
		        String insertSql =
		            "INSERT INTO reservations " +
		            "(user_id, reservation_date, reservation_time, content, content_text, trolley) " +
		            "VALUES (?,?,?,?,?,?)";

		        prst = con.prepareStatement(insertSql);
		        prst.setString(1, userId);
		        prst.setString(2, strDate);
		        prst.setString(3, strTime);
		        prst.setString(4, strContent);
		        prst.setString(5, contentText);
		        prst.setString(6, strTrolley);

		        prst.executeUpdate();

		        response.sendRedirect("top.jsp");

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (rs != null) rs.close();
		            if (prst != null) prst.close();
		            if (con != null) con.close();
		        } catch (SQLException e) {
		            e.printStackTrace();
		        }
		    }
	
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
