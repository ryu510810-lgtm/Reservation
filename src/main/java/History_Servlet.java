

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class History_Servlet
 */
@WebServlet("/History_Servlet")
public class History_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public History_Servlet() {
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
		
		    Connection con = null;
		    PreparedStatement prst = null;
		    ResultSet rs = null;

		    try {
		    	
		    	HttpSession session = request.getSession(false);
		    	if (session == null || session.getAttribute("userId") == null) {
		    	    response.sendRedirect("login.jsp");
		    	    return;
		    	}

		    	String userId = (String) session.getAttribute("userId");
		        
		    	
		        // JDBCドライバ読み込み
		        Class.forName("com.mysql.cj.jdbc.Driver");

		        // DB接続
		        con = DriverManager.getConnection(URL, USER, PASS);

		        // SQL
		        String sql =
		        	    "SELECT id, reservation_date, reservation_time, " +
		        	    "content, content_text, trolley " +
		        	    "FROM reservations " +
		        	    "WHERE user_id = ? " +
		        	    "ORDER BY reservation_date DESC, reservation_time DESC";

		        prst = con.prepareStatement(sql);
		        
		        prst.setString(1,userId);
		        
		        rs = prst.executeQuery();

		        // 結果を1件ずつ取得
		        ArrayList<ArrayList<String>> list = new ArrayList<>();

		        while (rs.next()) {
		            ArrayList<String> rec = new ArrayList<>();

		            rec.add(rs.getString("reservation_date")); // 0
		            rec.add(rs.getString("reservation_time")); // 1
		            rec.add(rs.getString("content"));          // 2
		            rec.add(rs.getString("content_text"));     // 3
		            rec.add(rs.getString("trolley"));          // 4
		            rec.add(rs.getString("id"));               // 5 ★予約ID

		            list.add(rec);
		        }

		    
		        request.setAttribute("list", list);
		        
		     // 履歴画面へ
			    RequestDispatcher rd = request.getRequestDispatcher("history.jsp");
			    rd.forward(request, response);
			

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        // 後処理（必ず閉じる）
		        try {
		        	//受け取るハコを切断する
					if(null != rs) {
						rs.close();
					}
					
					//運ぶ、（実行する）物
					if(null !=prst) {
						prst.close();
					}
					
					//接続先を切断する
					if (null != con) {
						con.close();
					}
		        } catch (Exception e) {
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
