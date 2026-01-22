

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_data_reservation_delete_confirm
 */
@WebServlet("/Corporation_data_reservation_delete_confirm")
public class Corporation_data_reservation_delete_confirm extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" +DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_data_reservation_delete_confirm() {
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
		
		 String reservationId = request.getParameter("reservation_id");
	     String confirm = request.getParameter("confirm");

	     try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {
	          Class.forName("com.mysql.cj.jdbc.Driver");

	            // 削除前確認
	            if (reservationId != null && confirm == null) {
	                String sql = "SELECT id, user_id, reservation_date, reservation_time, content " +
	                             "FROM reservations WHERE id=?";
	                try (PreparedStatement ps = con.prepareStatement(sql)) {
	                    ps.setString(1, reservationId);
	                    ResultSet rs = ps.executeQuery();
	                    if (rs.next()) {
	                        request.setAttribute("reservation_id", rs.getString("id"));
	                        request.setAttribute("user_id", rs.getString("user_id"));
	                        request.setAttribute("reservation_date", rs.getString("reservation_date"));
	                        request.setAttribute("reservation_time", rs.getString("reservation_time"));
	                        request.setAttribute("content", rs.getString("content"));
	                        request.getRequestDispatcher("/corporation_reservation_delete_confirm.jsp")
	                               .forward(request, response);
	                        return;
	                    }
	                }
	            }

	            // 削除確定
	            if ("yes".equals(confirm)) {
	                String delSql = "DELETE FROM reservations WHERE id=?";
	                try (PreparedStatement ps = con.prepareStatement(delSql)) {
	                    ps.setString(1, reservationId);
	                    ps.executeUpdate();
	                }
	            }

	            // 削除後またはキャンセル後は一覧画面へ
	            response.sendRedirect(request.getContextPath() + "/Corporation_Start_Servlet");

	        } catch (Exception e) {
	            throw new ServletException(e);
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
