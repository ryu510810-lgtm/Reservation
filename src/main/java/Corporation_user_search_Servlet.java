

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

/**
 * Servlet implementation class Corporation_user_search_Servlet
 */
@WebServlet("/Corporation_user_search_Servlet")
public class Corporation_user_search_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DATABASE_NAME = "sakuhin2025";
	    private static final String URL =
	            "jdbc:mysql://localhost:3306/" + DATABASE_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";

    /**
     * @see HttpServlet#HttpServlet()
     */
    public Corporation_user_search_Servlet() {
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

        String keyword = request.getParameter("keyword");
        if (keyword == null) keyword = "";

        ArrayList<ArrayList<String>> userList = new ArrayList<>();

        String sql =
            "SELECT " +
            "u.user_id, u.user_name, u.email, " +
            "i.contract, i.carname, i.car_number, i.tel " +
            "FROM users u " +
            "LEFT JOIN Info i ON u.email = i.email " +
            "WHERE u.user_name LIKE ? " +
            "ORDER BY u.user_id";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, "%" + keyword + "%");
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    ArrayList<String> user = new ArrayList<>();
                    user.add(rs.getString("user_id"));     // 0
                    user.add(rs.getString("user_name"));   // 1
                    user.add(rs.getString("email"));       // 2
                    user.add(rs.getString("contract"));    // 3
                    user.add(rs.getString("carname"));     // 4
                    user.add(rs.getString("car_number"));  // 5
                    user.add(rs.getString("tel"));         // 6

                    userList.add(user);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("userList", userList);

        RequestDispatcher rd =
            request.getRequestDispatcher("/corporation_serch.jsp");
        rd.forward(request, response);
    }


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
