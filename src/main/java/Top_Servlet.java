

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

/**
 * Servlet implementation class Top_Servlet
 */
@WebServlet("/Top_Servlet")
public class Top_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Top_Servlet() {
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
		    
		    // 予約済みマップ
		    Map<String, List<String>> reservedMap = new HashMap<>();
		    
		    try {
		        Class.forName("com.mysql.cj.jdbc.Driver");
		        try (
		            Connection con = DriverManager.getConnection(URL, USER, PASS);
		            PreparedStatement ps = con.prepareStatement(
		                "SELECT reservation_date, reservation_time FROM reservations");
		            ResultSet rs = ps.executeQuery();
		        ) {
		            while (rs.next()) {
		                // 日付を yyyy-MM-dd 形式で取得
		                String date = rs.getDate("reservation_date").toString();
		                
		                // 時間を文字列として取得（VARCHAR型対応）
		                String time = rs.getString("reservation_time");
		                
		                // HH:mm 形式に整形（もし秒が含まれている場合に対応）
		                if (time != null && time.length() > 5) {
		                    time = time.substring(0, 5);
		                }
		                
		                // マップに追加
		                reservedMap.computeIfAbsent(date, k -> new ArrayList<>()).add(time);
		            }
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		        throw new ServletException("データベースエラー: " + e.getMessage(), e);
		    }
		    
		    // 初期値保持
		    String selectedDate = request.getParameter("date") != null ? 
		        request.getParameter("date") : "";
		    String selectedTime = request.getParameter("time") != null ? 
		        request.getParameter("time") : "";
		    String[] selectedServices = request.getParameterValues("service");
		    
		    // ★ 追加: 単一のserviceパラメータも取得（top.jspからのリンク用）
		    String singleService = request.getParameter("service");
		    
		    String selectedTrolley = request.getParameter("trolley") != null ? 
		        request.getParameter("trolley") : "いいえ";
		    
		    // リクエスト属性に設定
		    request.setAttribute("reservedMap", reservedMap);
		    request.setAttribute("selectedDate", selectedDate);
		    request.setAttribute("selectedTime", selectedTime);
		    request.setAttribute("selectedServices", selectedServices);
		    request.setAttribute("selectedTrolley", selectedTrolley);
		    
		    // ★ 追加: 単一サービスも設定
		    request.setAttribute("selectedService", singleService);
		    
		    // JSPにフォワード
		    RequestDispatcher rd = request.getRequestDispatcher("reservation.jsp");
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
