

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_Reservation_Edit_Servlet
 */
@WebServlet("/Corporation_Reservation_Edit_Servlet")
public class Corporation_Reservation_Edit_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DB_NAME = "sakuhin2025";
	    private static final String URL =
	        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_Reservation_Edit_Servlet() {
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

	        // JSPフォームのname属性に合わせてパラメータ取得
	        String idStr = request.getParameter("id");
	        String reservationDate = request.getParameter("reservationDate");
	        String reservationTime = request.getParameter("reservationTime");
	        String content = request.getParameter("content");
	        String contentText = request.getParameter("contentText");
	        String trolley = request.getParameter("trolley");

	        // デバッグ
	        System.out.println("=== 受信パラメータ ===");
	        System.out.println("id: " + idStr);
	        System.out.println("reservationDate: " + reservationDate);
	        System.out.println("reservationTime: " + reservationTime);
	        System.out.println("content: " + content);
	        System.out.println("contentText: " + contentText);
	        System.out.println("trolley: " + trolley);

	        // IDチェック
	        if (idStr == null || idStr.isEmpty()) {
	            response.sendRedirect("Corporation_Start_Servlet");
	            return;
	        }

	        int id;
	        try {
	            id = Integer.parseInt(idStr);
	        } catch (NumberFormatException e) {
	            response.sendRedirect("Corporation_Start_Servlet");
	            return;
	        }

	        // 予約日・時間の必須チェック
	        if (reservationDate == null || reservationDate.isEmpty() ||
	            reservationTime == null || reservationTime.isEmpty()) {
	            response.sendRedirect("Corporation_Start_Servlet");
	            return;
	        }

	        // nullの場合は空文字に変換
	        content = (content != null) ? content : "";
	        contentText = (contentText != null) ? contentText : "";
	        trolley = (trolley != null) ? trolley : "";

	        Connection con = null;
	        PreparedStatement ps = null;

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            con = DriverManager.getConnection(URL, USER, PASS);

	            String sql = "UPDATE reservations SET " +
	                         "reservation_date = ?, " +
	                         "reservation_time = ?, " +
	                         "content = ?, " +
	                         "content_text = ?, " +
	                         "trolley = ? " +
	                         "WHERE id = ?";

	            ps = con.prepareStatement(sql);
	            ps.setString(1, reservationDate);
	            ps.setString(2, reservationTime);
	            ps.setString(3, content);
	            ps.setString(4, contentText);
	            ps.setString(5, trolley);
	            ps.setInt(6, id);

	            int result = ps.executeUpdate();
	            System.out.println("更新結果: " + result + "件");

	        } catch (Exception e) {
	            e.printStackTrace();
	            throw new ServletException("データベース更新エラー", e);
	        } finally {
	            try {
	                if (ps != null) ps.close();
	                if (con != null) con.close();
	            } catch (Exception e) {
	                e.printStackTrace();
	            }
	        }

	        // 更新後リダイレクト
	        response.sendRedirect("Corporation_Midway_Servlet");
	    }
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
