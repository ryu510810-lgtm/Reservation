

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
 * Servlet implementation class User_Data_Delete_Servlet
 */
@WebServlet("/User_Data_Delete_Servlet")
public class User_Data_Delete_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" +DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
       
 
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public User_Data_Delete_Servlet() {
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

        String userId = request.getParameter("user_id");
        String confirm = request.getParameter("confirm");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                /* =====================
                   ① 削除要求がある場合
                   ===================== */
                if (userId != null && !userId.isEmpty()) {

                    // 予約件数チェック
                    int count = 0;
                    String countSql =
                        "SELECT COUNT(*) FROM reservations WHERE user_id=?";
                    try (PreparedStatement ps = con.prepareStatement(countSql)) {
                        ps.setString(1, userId);
                        try (ResultSet rs = ps.executeQuery()) {
                            if (rs.next()) {
                                count = rs.getInt(1);
                            }
                        }
                    }

                    // 確認画面へ
                    if (count > 0 && confirm == null) {
                        request.setAttribute("user_id", userId);
                        request.setAttribute("count", count);
                        request.getRequestDispatcher(
                            "/corporation_data_delete_confirm.jsp")
                            .forward(request, response);
                        return;
                    }

                    /* =====================
                       ② 削除処理（確定）
                       ===================== */
                    con.setAutoCommit(false);
                    try {
                        // reservations
                        try (PreparedStatement ps =
                             con.prepareStatement(
                                 "DELETE FROM reservations WHERE user_id=?")) {
                            ps.setString(1, userId);
                            ps.executeUpdate();
                        }

                        // Info
                        try (PreparedStatement ps =
                             con.prepareStatement(
                                 "DELETE FROM Info WHERE name=?")) {
                            ps.setString(1, userId);
                            ps.executeUpdate();
                        }

                        // users
                        try (PreparedStatement ps =
                             con.prepareStatement(
                                 "DELETE FROM users WHERE user_id=?")) {
                            ps.setString(1, userId);
                            ps.executeUpdate();
                        }

                        con.commit(); // ← 超重要
                    } catch (Exception e) {
                        con.rollback(); // ← 超重要
                        throw e;
                    }
                }

                /* =====================
                   ③ ユーザー一覧表示
                   ===================== */
                response.sendRedirect(request.getContextPath() + "/Corporation_data_delete_Servlet");
                return;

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
