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
 * Servlet implementation class Institute_Add_Scholarship
 */
public class Institute_Add_Scholarship extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Institute_Add_Scholarship() {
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
		int  id = 0;
		int  instituteid = Integer.parseInt(request.getParameter("instituteid"));
		String title = request.getParameter("title");
		String eligibility = request.getParameter("eligibility");
		String amount = request.getParameter("amount");
		String deadline = request.getParameter("deadline");
		System.out.println("institute "+instituteid+" title"+title+"eligiblity " +eligibility+"amount "+amount+"deadline "+deadline);
		try {
			PreparedStatement ps = con.prepareStatement("Insert into scholarships values(?,?,?,?,?,?)");
			ps.setInt(1, id);
			ps.setInt(2,instituteid);
			ps.setString(3,title);
			ps.setString(4,eligibility);
			ps.setString(5,amount);
			ps.setString(6,deadline);
			int i =	ps.executeUpdate();
			if (i>0){
				response.sendRedirect("Institute_Add_Scholarships.html");
			}


		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		

		
		doGet(request, response);
	}

}
