

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_user_serch_history_Servlet
 */
@WebServlet("/Corporation_user_serch_history_Servlet")
public class Corporation_user_serch_history_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DATABASE_NAME = "sakuhin2025";
	    private static final String URL =
	            "jdbc:mysql://localhost:3306/" + DATABASE_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_user_serch_history_Servlet() {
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

	        String userId = request.getParameter("id");

	        ArrayList<ArrayList<String>> historyList = new ArrayList<>();
	        String userName = "";

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

	                /* ===== ユーザー名取得 ===== */
	                String userSql = "SELECT user_name FROM users WHERE user_id = ?";
	                try (PreparedStatement ps = con.prepareStatement(userSql)) {
	                    ps.setString(1, userId);
	                    ResultSet rs = ps.executeQuery();
	                    if (rs.next()) {
	                        userName = rs.getString("user_name");
	                    }
	                }

	                /* ===== 予約履歴取得 ===== */
	                String historySql =
	                    "SELECT reservation_date, reservation_time, content, content_text, trolley " +
	                    "FROM reservations WHERE user_id = ? " +
	                    "ORDER BY reservation_date DESC, reservation_time DESC";

	                try (PreparedStatement ps = con.prepareStatement(historySql)) {
	                    ps.setString(1, userId);
	                    ResultSet rs = ps.executeQuery();

	                    while (rs.next()) {
	                        ArrayList<String> h = new ArrayList<>();
	                        h.add(rs.getString("reservation_date"));
	                        h.add(rs.getString("reservation_time"));
	                        h.add(rs.getString("content"));
	                        h.add(rs.getString("content_text"));
	                        h.add(rs.getString("trolley"));
	                        historyList.add(h);
	                    }
	                }
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        request.setAttribute("historyList", historyList);
	        request.setAttribute("userName", userName);

	        request.getRequestDispatcher("/corporation_user_serch_history.jsp")
	               .forward(request, response);
	    }
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
