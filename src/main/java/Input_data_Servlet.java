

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

/**
 * Servlet implementation class Input_data_Servlet
 */
@WebServlet("/Input_data_Servlet")
public class Input_data_Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DATABASE_NAME = "sakuhin2025";
	private static final String PROPATIES = "?characterEncoding=utf-8";
	private static final String URL = "jdbc:mysql://localhost:3306/" +DATABASE_NAME + PROPATIES;
	private static final String USER = "root";
	private static final String PASS = "";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Input_data_Servlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		request.setCharacterEncoding("UTF8");
		
		//契約者情報
		String strContract = request.getParameter("contract");
		//車種
		String strCarname = request.getParameter("carname"); 
		//ナンバー
		String strNumber = request.getParameter("number");
		//個人情報
		String strName = request.getParameter("name");
		String strTel = request.getParameter("tel");
		String strEmail = request.getParameter("email");
		String strPass = request.getParameter("password");
		//ボタン
		String strBtn = request.getParameter("btn");
		
		
		
		
		Connection con = null;
		PreparedStatement prst = null;
		ResultSet rs = null;
		
		
		//ここから
		try {
			//通常（正常処理）
			Class.forName("com.mysql.cj.jdbc.Driver");

			con = DriverManager.getConnection(URL, USER, PASS);
			
			System.out.println("DB接続完了！！");
			
			//契約内容に対して番号を振り当てる
			String sql = "INSERT INTO Info (contract, carname, car_number, name, tel, email) VALUES (?, ?, ?, ?, ?,?);";
			
			prst = con.prepareStatement(sql);
			System.out.println(prst.toString());
			
			
			 prst.setString(1, strContract);
	         prst.setString(2, strCarname);
	         prst.setString(3, strNumber);
	         prst.setString(4, strName);
	         prst.setString(5, strTel);
	         prst.setString(6, strEmail);
			
			System.out.println(prst.toString());
			prst.executeUpdate();
			
			
			
			
			String sqlUsers = "INSERT INTO users (user_id,email, pass,user_name) VALUES (?,?,?,?)";
			prst = con.prepareStatement(sqlUsers);
			prst.setString(1, strName);
			prst.setString(2, strEmail);
			prst.setString(3, strPass);
			prst.setString(4, strName);
			prst.executeUpdate();
			
			
			
			RequestDispatcher rd = request.getRequestDispatcher("/corporation_input_data_complete.jsp");
			
			rd.forward(request,response);
			
			

		} catch (ClassNotFoundException | SQLException e) {//｜はorと同じ
			//try{}内で起きた例外処理（異常処理）を受け取り行う
			// TODO 自動生成された catch ブロック
			e.printStackTrace();
		} finally {
			//con.class
			//try でも　catchに行っても必ず行う事後処理を記述
			try {
				
				//受け取るハコを切断する
				if(null != rs) {
					rs.close();
				}
				
				//運ぶ、（実行する）物
				if(null !=prst) {
					prst.close();
				}
				
				//接続先を切断する
				if (null != con) {
					con.close();
				}
				

			} catch (SQLException e) {
				// TODO 自動生成された catch ブロック
				e.printStackTrace();
			}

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
