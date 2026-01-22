

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Corporation_data_reservation_delete_Servlet
 */
@WebServlet("/Corporation_data_reservation_delete_Servlet")
public class Corporation_data_reservation_delete_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" +DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_data_reservation_delete_Servlet() {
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
	        String deleteId = request.getParameter("reservation_id");

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {
		
		 /* ===== 一覧取得 ===== */
        ArrayList<ArrayList<String>> reserveList = new ArrayList<>();

        String sql =
            "SELECT id, user_id, reservation_date, reservation_time, content " +
            "FROM reservations " +
            "ORDER BY reservation_date, reservation_time";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ArrayList<String> row = new ArrayList<>();
                row.add(rs.getString("id"));              // ←重要
                row.add(rs.getString("user_id"));
                row.add(rs.getString("reservation_date"));
                row.add(rs.getString("reservation_time"));
                row.add(rs.getString("content"));
                reserveList.add(row);
            }
        }

        request.setAttribute("reserveList", reserveList);
        request.getRequestDispatcher("/corporation_reservation_delete.jsp")
               .forward(request, response);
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
