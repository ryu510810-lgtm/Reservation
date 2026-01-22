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
import javax.servlet.http.HttpSession;

@WebServlet("/Login_Servlet")
public class Login_Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_NAME = "sakuhin2025";
    private static final String URL =
        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
    private static final String USER = "root";
    private static final String PASS = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String pass = request.getParameter("pass");

        if (email == null || pass == null || email.isEmpty() || pass.isEmpty()) {
            request.setAttribute("error", "メールアドレスとパスワードを入力してください");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);

            String sql =
                "SELECT user_id, pass FROM users WHERE email = ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, email);

            rs = ps.executeQuery();

            if (rs.next()) {
                String userId = rs.getString("user_id");
                String dbPass = rs.getString("pass");

                if (pass.equals(dbPass)) {
                    // ログイン成功
                    HttpSession session = request.getSession(true);

                    session.setAttribute("userId", userId); // 既存
                    session.setAttribute("email", email);   // ← ★これを追加★

                    System.out.println("LOGIN SUCCESS userId = " + userId);
                    System.out.println("LOGIN SUCCESS email  = " + email);

                    response.sendRedirect("top.jsp");
                    return;
                }

            }

            // ログイン失敗
            request.setAttribute("error", "メールアドレスまたはパスワードが違います");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);

        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
