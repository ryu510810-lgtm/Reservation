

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

/**
 * Servlet implementation class Reservation_Servlet
 */
@WebServlet("/Corporation_Reservation_Servlet")
public class Corporation_Reservation_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_Reservation_Servlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		//reservation.jspから受け取る
		request.setCharacterEncoding("UTF8");

        String strDate = request.getParameter("reservation-date");
        String strTime = request.getParameter("reservation-time");
        String strName = request.getParameter("name");
        String strContent = request.getParameter("content");
        String contentText = request.getParameter("content_text");
        String strTrolley = request.getParameter("trolley");
        String strBtn = request.getParameter("btn");


        if(strBtn.equals("back")) {
        	response.sendRedirect("/sakuhin2025/corporation_reservation.jsp");
        	return;
        }
        
        if (strDate == null || strTime == null || strDate.isEmpty() || strTime.isEmpty()) {
            response.getWriter().write("日付と時間を選択してください");
            return;
        }

        
        Connection con = null;
		PreparedStatement prst = null;
		ResultSet rs = null;
        
		try {
			
			//通常（正常処理）
			Class.forName("com.mysql.cj.jdbc.Driver");

			con = DriverManager.getConnection(URL, USER, PASS);
			
			System.out.println("DB接続完了！！");
			
			
			String usersql = "INSERT INTO users(user_id,user_name, email , pass) VALUES (?,?,?,?);";
			prst = con.prepareStatement(usersql);
			System.out.println(prst.toString());
			
			 prst.setString(1,strName);
			 prst.setString(2,strName);
			 prst.setString(3," ");
			 prst.setString(4," ");
			 
			 System.out.println(prst.toString());
			 prst.executeUpdate();

			
			
			String reservationsql = "INSERT INTO reservations(user_id,reservation_date, reservation_time, content, content_text, trolley) VALUES (?,?, ?, ?, ?, ?);";
			prst = con.prepareStatement(reservationsql);
			System.out.println(prst.toString());
			
			 prst.setString(1, strName);
			 prst.setString(2, strDate);
	         prst.setString(3, strTime);
	         prst.setString(4, strContent);
	         prst.setString(5, contentText);
	         prst.setString(6, strTrolley);
	
	         
			System.out.println(prst.toString());
			prst.executeUpdate();
			
			
			
			RequestDispatcher rd = request.getRequestDispatcher("/Corporation_Start_Servlet");
			rd.forward(request, response);

		
			
		} catch (ClassNotFoundException | SQLException e) {//｜はorと同じ
			//try{}内で起きた例外処理（異常処理）を受け取り行う
			// TODO 自動生成された catch ブロック
			e.printStackTrace();
		} finally {
			//con.class
			//try でも　catchに行っても必ず行う事後処理を記述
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
				

			} catch (SQLException e) {
				// TODO 自動生成された catch ブロック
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
