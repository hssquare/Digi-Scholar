<%@ page import="java.sql.*" %>
<%@ page import="Digi_Scholar.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>View Student Applications</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
  <style>
    body {
      background: linear-gradient(to right, #8360c3, #2ebf91);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      padding: 20px;
    }
    .application-card {
      animation: slide-up 0.6s ease;
      border-radius: 1rem;
      box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
      background-color: white;
    }
    @keyframes slide-up {
      from { transform: translateY(20px); opacity: 0; }
      to { transform: translateY(0); opacity: 1; }
    }
  </style>
</head>
<body>
  <div class="container">
    <h2 class="text-center text-white mb-4">Student Applications</h2>
    <div class="row g-4">
      <%
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
          con = DbConnection.connect();
          stmt = con.createStatement();
          rs = stmt.executeQuery("SELECT * FROM student_registration");

          while(rs.next()) {
      %>
      <div class="col-md-4">
        <div class="p-4 application-card">
          <h5><i class="fas fa-user"></i> <%= rs.getString("name") %></h5>
          <p><i class="fas fa-book"></i> Course: <%= rs.getString("course") %></p>
          <p><i class="fas fa-envelope"></i> Email: <%= rs.getString("contact") %></p>
          <p><i class="fas fa-phone"></i> Contact: <%= rs.getString("email") %></p>
        </div>
      </div>
      <%
          }
        } catch (Exception e) {
      %>
      <div class="col-12">
        <div class="alert alert-danger">Error loading applications: <%= e.getMessage() %></div>
      </div>
      <%
        } finally {
          if(rs != null) rs.close();
          if(stmt != null) stmt.close();
          if(con != null) con.close();
        }
      %>
    </div>
  </div>
</body>
</html>
