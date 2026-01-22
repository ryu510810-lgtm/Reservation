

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
 * Servlet implementation class Reservation_update_Servlet
 */
@WebServlet("/Reservation_update_Servlet")
public class Reservation_update_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DB_NAME = "sakuhin2025";
	    private static final String URL =
	        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Reservation_update_Servlet() {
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

	        int id = Integer.parseInt(request.getParameter("id"));
	        String date = request.getParameter("date");
	        String time = request.getParameter("time");
	        String content = request.getParameter("content");
	        String contentText = request.getParameter("contentText");
	        String trolley = request.getParameter("trolley");

	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            try (Connection con = DriverManager.getConnection(URL, USER, PASS)) {

	                String sql =
	                    "UPDATE reservations SET " +
	                    "reservation_date=?, reservation_time=?, content=?, content_text=?, trolley=? " +
	                    "WHERE id=?";

	                PreparedStatement ps = con.prepareStatement(sql);
	                ps.setString(1, date);
	                ps.setString(2, time);
	                ps.setString(3, content);
	                ps.setString(4, contentText);
	                ps.setString(5, trolley);
	                ps.setInt(6, id);

	                ps.executeUpdate();
	            }

	        } catch (Exception e) {
	            throw new ServletException(e);
	        }

	        // 更新後は履歴へ
	        response.sendRedirect("History_Servlet");
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
