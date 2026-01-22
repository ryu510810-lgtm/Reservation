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

@WebServlet("/Corporation_data_delete_Servlet")
public class Corporation_data_delete_Servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String DATABASE_NAME = "sakuhin2025";
    private static final String PROPATIES = "?characterEncoding=utf-8";
    private static final String URL =
        "jdbc:mysql://localhost:3306/" + DATABASE_NAME + PROPATIES;
    private static final String USER = "root";
    private static final String PASS = "";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF8");

        String btn = request.getParameter("btn");
        String userId = request.getParameter("user_id");

        /* =====================
           ① 画面遷移
           ===================== */
        if (btn != null) {
            if ("user".equals(btn)) {
                response.sendRedirect(request.getContextPath() + "/user_data_delete.jsp");
                return;
            }
            if ("visitday".equals(btn)) {
                response.sendRedirect(request.getContextPath() + "/visitday_data_delete.jsp");
                return;
            }
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                /* =====================
                   ② 削除処理
                   ===================== */
                if (userId != null && !userId.isEmpty()) {

                    // Info（先に削除）
                    String sqlInfo = "DELETE FROM Info WHERE name=?";
                    try (PreparedStatement ps = con.prepareStatement(sqlInfo)) {
                        ps.setString(1, userId);
                        ps.executeUpdate();
                    }

                    // users
                    String sqlUser = "DELETE FROM users WHERE user_id=?";
                    try (PreparedStatement ps = con.prepareStatement(sqlUser)) {
                        ps.setString(1, userId);
                        ps.executeUpdate();
                    }
                }

                /* =====================
                   ③ ユーザー一覧取得
                   ===================== */
                ArrayList<ArrayList<String>> userList = new ArrayList<>();

                String sql = "SELECT user_id, user_name FROM users ORDER BY user_id";
                try (
                    PreparedStatement ps = con.prepareStatement(sql);
                    ResultSet rs = ps.executeQuery();
                ) {
                    while (rs.next()) {
                        ArrayList<String> row = new ArrayList<>();
                        row.add(rs.getString("user_id"));
                        row.add(rs.getString("user_name"));
                        userList.add(row);
                    }
                }

                request.setAttribute("userList", userList);
                RequestDispatcher rd =
                    request.getRequestDispatcher("/user_data_delete.jsp");
                rd.forward(request, response);
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
