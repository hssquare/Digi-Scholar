package Digi_Scholar;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



/**
 * Servlet implementation class Institute_Manage
 */
public class Institute_Manage extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Institute_Manage() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		int id = 0;
		String name=request.getParameter("name");
		String location=request.getParameter("location");
		String  contact=request.getParameter("contact");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		Connection con=DbConnection.connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("insert into institute_registration values(?,?,?,?,?,?)");
			pstmt.setInt(1, id);
			pstmt.setString(2, name);
			pstmt.setString(3,location);
			pstmt.setString(4,contact);
			pstmt.setString(5,email);
			pstmt.setString(6,password);
			
			int i=pstmt.executeUpdate();
			
			if(i>0){
				response.sendRedirect("Admin_Dashboard.html");
			}
			else{
				response.sendRedirect("error.html");
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		doGet(request, response);
	}

}
