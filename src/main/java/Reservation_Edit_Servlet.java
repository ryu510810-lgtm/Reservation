

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class Reservation_Edit_Servlet
 */
@WebServlet("/Reservation_Edit_Servlet")
public class Reservation_Edit_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DB_NAME = "sakuhin2025";
	    private static final String URL =
	        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Reservation_Edit_Servlet() {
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

	        HttpSession session = request.getSession(false);
	        if (session == null || session.getAttribute("userId") == null) {
	            response.sendRedirect("/sakuhin2025/History_Servlet");
	            return;
	        }

	        String mode = request.getParameter("mode"); // edit / delete
	        int id = Integer.parseInt(request.getParameter("id"));

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

	                // ===== 削除処理 =====
	                if ("delete".equals(mode)) {

	                    String sql = "DELETE FROM reservations WHERE id = ?";
	                    PreparedStatement ps = con.prepareStatement(sql);
	                    ps.setInt(1, id);
	                    ps.executeUpdate();

	                    response.sendRedirect("History_Servlet");
	                    return;
	                }

	             // ===== 変更画面表示 =====
	                if ("edit".equals(mode)) {

	                    String currentDate = null;
	                    String currentTime = null;

	                    String sql =
	                        "SELECT reservation_date, reservation_time, content, content_text, trolley " +
	                        "FROM reservations WHERE id = ?";

	                    PreparedStatement ps = con.prepareStatement(sql);
	                    ps.setInt(1, id);
	                    ResultSet rs = ps.executeQuery();

	                    if (rs.next()) {
	                        currentDate = rs.getString("reservation_date");
	                        currentTime = rs.getString("reservation_time");

	                        request.setAttribute("id", id);
	                        request.setAttribute("date", currentDate);
	                        request.setAttribute("time", currentTime);
	                        request.setAttribute("content", rs.getString("content"));
	                        request.setAttribute("contentText", rs.getString("content_text"));
	                        request.setAttribute("trolley", rs.getString("trolley"));
	                    }

	                    // ===== 予約済み時間取得（自分の予約を除外）=====
	                    Map<String, List<String>> reservedMap = new HashMap<>();

	                    String sql2 =
	                        "SELECT reservation_date, reservation_time " +
	                        "FROM reservations " +
	                        "WHERE reservation_date >= CURDATE() " +
	                        "AND NOT (reservation_date = ? AND reservation_time = ?)";

	                    PreparedStatement ps2 = con.prepareStatement(sql2);
	                    ps2.setString(1, currentDate);
	                    ps2.setString(2, currentTime);

	                    ResultSet rs2 = ps2.executeQuery();

	                    while (rs2.next()) {
	                        String date = rs2.getString("reservation_date");
	                        String time = rs2.getString("reservation_time");

	                        reservedMap
	                            .computeIfAbsent(date, k -> new ArrayList<>())
	                            .add(time);
	                    }

	                    request.setAttribute("reservedMap", reservedMap);

	                    RequestDispatcher rd =
	                        request.getRequestDispatcher("reservation_edit.jsp");
	                    rd.forward(request, response);
	                }
	            }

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
