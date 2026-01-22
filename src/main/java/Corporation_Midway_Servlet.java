import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Calendar;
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

@WebServlet("/Corporation_Midway_Servlet")
public class Corporation_Midway_Servlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String DATABASE_NAME = "sakuhin2025";
    private static final String URL =
            "jdbc:mysql://localhost:3306/" + DATABASE_NAME + "?characterEncoding=utf-8";
    private static final String USER = "root";
    private static final String PASS = "";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        /* =========================
         * ① サイドバーのボタン処理
         * ========================= */
        String strBtn = request.getParameter("btn");

        if (strBtn != null) {   // ← ★ null対策（超重要）
            switch (strBtn) {
                case "home":
                	response.sendRedirect("/sakuhin2025/Corporation_Start_Servlet");
                	return;
                case "date":
                    response.sendRedirect("/sakuhin2025/input_data.jsp");
                    return;
                case "visitday":
                    response.sendRedirect("/sakuhin2025/input_visitday.jsp");
                    return;
                case "history":
                	response.sendRedirect("/sakuhin2025/Corporation_history_Servlet");
                	return;
                case "serch":
                	response.sendRedirect("/sakuhin2025/corporation_serch.jsp");
                	return;	
                case "delete":
                    response.sendRedirect("/sakuhin2025/corporation_delete.jsp");
                    return;
            }
        }

        /* ===== 週移動 ===== */
        int weekOffset = 0;
        String week = request.getParameter("week");
        if (week != null) {
            try { weekOffset = Integer.parseInt(week); }
            catch (NumberFormatException e) {}
        }

        /* ===== 日付リスト ===== */
        List<String> dateList = new ArrayList<>();
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, weekOffset * 7);

        for (int i = 0; i < 14; i++) {
            dateList.add(String.format("%tF", cal));
            cal.add(Calendar.DATE, 1);
        }

        Set<String> reservedSet = new HashSet<>();
        Map<String, String> reservationInfoMap = new HashMap<>();
        Map<String, Integer> reservationIdMap = new HashMap<>();

        try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

            String sql =
                "SELECT r.id, r.reservation_date, r.reservation_time, " +
                "r.content, r.trolley, u.user_name " +
                "FROM reservations r " +
                "JOIN users u ON r.user_id = u.user_id";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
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

                reservationIdMap.put(key, id);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("dateList", dateList);
        request.setAttribute("reservedSet", reservedSet);
        request.setAttribute("reservationInfoMap", reservationInfoMap);
        request.setAttribute("reservationIdMap", reservationIdMap);
        request.setAttribute("weekOffset", weekOffset);

        request.getRequestDispatcher("/corporation_ReservationStatus.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
