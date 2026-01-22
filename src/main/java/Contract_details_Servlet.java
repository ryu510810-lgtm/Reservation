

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
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class Contract_details_Servlet
 */
@WebServlet("/Contract_details_Servlet")
public class Contract_details_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private static final String DB_NAME = "sakuhin2025";
	    private static final String URL =
	        "jdbc:mysql://localhost:3306/" + DB_NAME + "?characterEncoding=utf-8";
	    private static final String USER = "root";
	    private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Contract_details_Servlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		 HttpSession session = request.getSession(false);
		    if (session == null || session.getAttribute("email") == null) {
		        response.sendRedirect("login.jsp");
		        return;
		    }

		    String email = (String) session.getAttribute("email");

		    try (
		        Connection con = DriverManager.getConnection(URL, USER, PASS);
		        PreparedStatement ps = con.prepareStatement(
		            "SELECT contract, carname, car_number, name, tel, email FROM Info WHERE email = ?"
		        )
		    ) {
		        ps.setString(1, email);
		        ResultSet rs = ps.executeQuery();

		        if (rs.next()) {
		            request.setAttribute("contract", rs.getString("contract"));
		            request.setAttribute("carname", rs.getString("carname"));
		            request.setAttribute("number", rs.getString("car_number"));
		            request.setAttribute("name", rs.getString("name"));
		            request.setAttribute("tel", rs.getString("tel"));
		            request.setAttribute("email", rs.getString("email"));
		        }

		        request.getRequestDispatcher("/Contract_details.jsp")
		               .forward(request, response);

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
