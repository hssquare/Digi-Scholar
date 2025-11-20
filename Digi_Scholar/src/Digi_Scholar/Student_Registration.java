package Digi_Scholar;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;

import javax.servlet.http.HttpServletResponse;
/**
 * Servlet implementation class Student_Registration
 */
public class Student_Registration extends HttpServlet {

	private static final long serialVersionUID = 1L;     
    /**
     * @see HttpServlet#HttpServlet()
  
     */
    public Student_Registration() {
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
		
		Connection con = DbConnection.connect();
		
		int id=0;
		String name = request.getParameter("Student_Name");
		String course = request.getParameter("Student_Course");
		String contact = request.getParameter("Student_Contact");
		String email = request.getParameter("Student_Email");
		String password = request.getParameter("Student_Password");
		
		
		PreparedStatement pstmt;
		try {
			pstmt = con.prepareStatement("Insert into student_registration values(?,?,?,?,?,?)");
			pstmt.setInt(1, id);
			pstmt.setString(2, name);
			pstmt.setString(3, course);
			pstmt.setString(4, contact);
			pstmt.setString(5, email);
			pstmt.setString(6, password);
			
			int i = pstmt.executeUpdate();
			if(i>0){
				response.sendRedirect("Student_Login.html");
			} else{
				request.setCharacterEncoding("error.html");
			}

			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		doGet(request, response);
	}

}
