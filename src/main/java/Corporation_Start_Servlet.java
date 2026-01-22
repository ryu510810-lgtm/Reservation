

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Corporation_Start_Servlet")
public class Corporation_Start_Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_NAME = "sakuhin2025";
    private static final String URL =
        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=UTF-8&serverTimezone=Asia/Tokyo";
    private static final String USER = "root";
    private static final String PASS = "";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	Connection con = null;
        PreparedStatement prst = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);

            String todayStr = LocalDate.now().toString();
            ArrayList<ArrayList<String>> todayList = new ArrayList<>();

            // reservations テーブルのみから取得
            String sql =
                "SELECT reservation_time, user_id, content_text, content, trolley " +
                "FROM reservations " +
                "WHERE reservation_date = ? " +
                "ORDER BY reservation_time";

            prst = con.prepareStatement(sql);
            prst.setString(1, todayStr);

            rs = prst.executeQuery();

            while (rs.next()) {
                ArrayList<String> row = new ArrayList<>();
                row.add(rs.getString("reservation_time")); // 時間
                row.add(rs.getString("user_id"));          // 名前（user_idで代用）
                row.add(rs.getString("content_text"));     // 作業内容
                row.add(rs.getString("content"));          // 詳細
                row.add(rs.getString("trolley"));          // 台車
                todayList.add(row);
            }

            System.out.println("本日の予約件数: " + todayList.size());

            request.setAttribute("today", todayStr);
            request.setAttribute("todayList", todayList);

            RequestDispatcher rd = request.getRequestDispatcher("/corporation_top.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("/corporation_top.jsp");
            rd.forward(request, response);
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
     }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
