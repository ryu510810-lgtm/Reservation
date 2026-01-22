

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_Reservation_Edit_Load_Servlet
 */
@WebServlet("/Corporation_Reservation_Edit_Load_Servlet")
public class Corporation_Reservation_Edit_Load_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DB_NAME = "sakuhin2025";
	 private static final String URL =
	  "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
	 private static final String USER = "root";
	 private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_Reservation_Edit_Load_Servlet() {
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

	        int id = Integer.parseInt(request.getParameter("id"));

	        Connection con = null;
	        PreparedStatement ps = null;
	        ResultSet rs = null;

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            con = DriverManager.getConnection(URL, USER, PASS);

	            // ① 現在の予約情報
	         // 修正版 SQL
	            String sql =
	                "SELECT reservation_date, reservation_time, content, content_text, trolley, user_id " +
	                "FROM reservations WHERE id = ?";

	            // PreparedStatement はそのまま
	            ps = con.prepareStatement(sql);
	            ps.setInt(1, id);
	            rs = ps.executeQuery();

	            if (!rs.next()) {
	                response.sendRedirect("Corporation_Start_Servlet");
	                return;
	            }

	            String reservationDate = rs.getString("reservation_date");
	            String reservationTime = rs.getString("reservation_time");
	            String content = rs.getString("content");
	            String contentText = rs.getString("content_text");
	            String trolley = rs.getString("trolley");
	            String userId = rs.getString("user_id");

	            // name は削除（存在しないため）



	            rs.close();
	            ps.close();

	            // ② 予約済み時間一覧（日付別）
	            String sql2 =
	                "SELECT reservation_date, reservation_time " +
	                "FROM reservations";

	            ps = con.prepareStatement(sql2);
	            rs = ps.executeQuery();

	            Map<String, List<String>> reservedMap = new HashMap<>();

	            while (rs.next()) {
	                String date = rs.getString("reservation_date");
	                String time = rs.getString("reservation_time");

	                reservedMap
	                    .computeIfAbsent(date, k -> new ArrayList<>())
	                    .add(time);
	            }

	            // JSPへ渡す
	            request.setAttribute("id", id);
	            request.setAttribute("reservationDate", reservationDate);
	            request.setAttribute("reservationTime", reservationTime);

	            request.setAttribute("userId", userId);
	            request.setAttribute("content", content);
	            request.setAttribute("contentText", contentText);
	            request.setAttribute("trolley", trolley);
	            request.setAttribute("userId", userId);

	            request.setAttribute("reservedMap", reservedMap);

	            request.getRequestDispatcher("corporation_reservation_edit.jsp")
	                   .forward(request, response);

	        } catch (Exception e) {
	            throw new ServletException("データベース読み込みエラー", e);
	        } finally {
	            try {
	                if (rs != null) rs.close();
	                if (ps != null) ps.close();
	                if (con != null) con.close();
	            } catch (Exception e) {}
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
