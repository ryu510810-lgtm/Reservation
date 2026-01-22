

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_history_Servlet
 */
@WebServlet("/Corporation_history_Servlet")
public class Corporation_history_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
  
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_history_Servlet() {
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

	        /* ===============================
	         * 表示開始日（カレンダー）
	         * =============================== */
	        String startDateParam = request.getParameter("startDate");

	        LocalDate startDate;
	        if (startDateParam == null || startDateParam.isEmpty()) {
	            startDate = LocalDate.now();     // 初期表示：今日
	        } else {
	            startDate = LocalDate.parse(startDateParam);
	        }
	        
	        /* ===============================
	         * 14日分の日付リスト
	         * =============================== */
	        List<String> dateList = new ArrayList<>();
	        for (int i = 0; i < 14; i++) {   // ★ 10 → 14
	            dateList.add(startDate.plusDays(i).toString());
	        }


	        /* ===============================
	         * 前へ／次へ用
	         * =============================== */
	        String prevDate = startDate.minusDays(14).toString();
	        String nextDate = startDate.plusDays(14).toString();

	        /* ===============================
	         * 予約データ取得
	         * =============================== */
	        Set<String> reservedSet = new HashSet<>();
	        Map<String, String> reservationInfoMap = new HashMap<>();

	        try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

	            String sql =
	                "SELECT r.reservation_date, r.reservation_time, " +
	                "r.content, r.trolley, u.user_name " +
	                "FROM reservations r " +
	                "JOIN users u ON r.user_id = u.user_id";

	            PreparedStatement ps = con.prepareStatement(sql);
	            ResultSet rs = ps.executeQuery();

	            while (rs.next()) {
	                String date = rs.getString("reservation_date");
	                String time = rs.getString("reservation_time");

	                String key = date + "_" + time;
	                reservedSet.add(key);

	                reservationInfoMap.put(key,
	                    "日付：" + date + "\n" +
	                    "時間：" + time + "\n" +
	                    "予約者：" + rs.getString("user_name") + "\n" +
	                    "内容：" + rs.getString("content") + "\n" +
	                    "台車：" + rs.getString("trolley")
	                );
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        /* ===============================
	         * JSPへ渡す
	         * =============================== */
	        request.setAttribute("dateList", dateList);
	        request.setAttribute("reservedSet", reservedSet);
	        request.setAttribute("reservationInfoMap", reservationInfoMap);

	        request.setAttribute("startDate", startDate.toString());
	        request.setAttribute("prevDate", prevDate);
	        request.setAttribute("nextDate", nextDate);

	        request.getRequestDispatcher("/corporation_history.jsp")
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
