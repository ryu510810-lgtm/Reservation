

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
 * Servlet implementation class Corporation_data_ReservationStatus_Servlet
 */
@WebServlet("/Corporation_data_ReservationStatus_Servlet")
public class Corporation_data_ReservationStatus_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" +DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
    
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_data_ReservationStatus_Servlet() {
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

        String date = request.getParameter("date");
        String time = request.getParameter("time");

        if (date == null || time == null) {
            response.sendRedirect(request.getContextPath() + "/Corporation_Start_Servlet");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

                String sql =
                    "DELETE FROM reservations " +
                    "WHERE reservation_date = ? AND reservation_time = ?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, date);
                    ps.setString(2, time);
                    ps.executeUpdate();
                }
            }

            // 削除後、一覧へ戻す
            response.sendRedirect(request.getContextPath() + "/Corporation_Midway_Servlet");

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
