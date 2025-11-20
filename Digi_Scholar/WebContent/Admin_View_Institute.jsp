<%@ page import="java.sql.*" %>
<%@ page import="Digi_Scholar.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Institute List</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <style>
    /* (Same styles as your animated gradient design) */
    * { box-sizing: border-box; margin:0; padding:0; }
    body {
      font-family:'Segoe UI',sans-serif;
      background: linear-gradient(135deg,#c3cfe2,#c3e0e5);
      min-height:100vh; padding:40px 20px;
      display:flex; flex-direction:column; align-items:center;
      animation:bgShift 12s ease infinite;
    }
    @keyframes bgShift {
      0%,100% { background: linear-gradient(135deg,#c3cfe2,#c3e0e5); }
      50%      { background: linear-gradient(135deg,#fbc2eb,#a6c1ee); }
    }
    h1 {
      font-size:2.5rem; margin-bottom:30px;
      background: linear-gradient(90deg,#667eea,#764ba2);
      -webkit-background-clip:text; color:transparent;
      animation:fadeIn 1s ease; text-align:center;
    }
    @keyframes fadeIn {
      from { opacity:0; transform:translateY(-20px); }
      to   { opacity:1; transform:translateY(0);     }
    }
    h1 .fa-university {
      display:inline-block; animation:iconBounce 2s ease-in-out infinite;
    }
    @keyframes iconBounce {
      0%,100% { transform:translateY(0); }
      50% { transform:translateY(-6px); }
    }
    .institute-container {
      display:grid;
      grid-template-columns:repeat(auto-fit, minmax(300px,1fr));
      gap:25px; width:100%; max-width:1200px;
      animation:slideUp 1s ease;
    }
    @keyframes slideUp {
      from { opacity:0; transform:translateY(30px); }
      to   { opacity:1; transform:translateY(0);     }
    }
    .card {
      background: linear-gradient(145deg,#fff,#f7f9fc);
      border-radius:12px; padding:20px;
      box-shadow:0 10px 20px rgba(0,0,0,0.15);
      transition:transform .3s, box-shadow .3s;
      position:relative; overflow:hidden; z-index:1;
    }
    .card::before {
      content:''; position:absolute; top:0; left:0;
      width:100%; height:4px;
      background: linear-gradient(90deg,#89f7fe,#66a6ff);
      transform:scaleX(0); transform-origin:left;
      transition:transform .5s ease-in-out; z-index:2;
    }
    .card::after {
      content:'\f19d'; /* 🧢 */
      font-family:'Font Awesome 6 Free'; font-weight:900;
      position:absolute; top:15px; right:20px;
      font-size:3.5rem; color:rgba(102,126,234,0.1);
      z-index:-1; transition:transform .4s, color .4s;
    }
    .card:hover {
      transform:translateY(-5px);
      box-shadow:0 20px 30px rgba(0,0,0,0.2);
    }
    .card:hover::before { transform:scaleX(1); }
    .card:hover::after {
      transform:rotate(15deg) scale(1.1);
      color:rgba(102,126,234,0.15);
    }
    .card h2 {
      font-size:1.3rem; margin-bottom:10px; color:#333;
    }
    .card p {
      font-size:.95rem; margin:5px 0; color:#555; position:relative; z-index:2;
    }
    .card i {
      margin-right:8px; color:#666; width:20px; text-align:center;
      transition:color .3s, transform .3s;
    }
    .card:hover i {
      color:#667eea; transform:scale(1.15);
    }
  </style>
</head>
<body>

  <h1><i class="fas fa-university"></i> List of Registered Institutes</h1>
  <div class="institute-container">
    <% 
		Connection con=DbConnection.connect();
    	PreparedStatement ps = con.prepareStatement("select * from institute_registration ");
        ResultSet rs = ps.executeQuery();
        // 3) Loop through results and render a card for each
        while(rs.next()) {
          String id      = rs.getString("id");
          String name    = rs.getString("name");
          String email   = rs.getString("email");
          String contact = rs.getString("contact");
    %>
      <div class="card">
        <h2><i class="fas fa-id-badge"></i> ID: <%= id %></h2>
        <p><i class="fas fa-building"></i> <%= name %></p>
        <p><i class="fas fa-envelope"></i> <%= email %></p>
        <p><i class="fas fa-phone"></i> <%= contact %></p>
      </div>
    <% 
        }
      } catch(Exception e) {
        e.printStackTrace();
    %>
      <div class="card">
        <p>Error loading institutes.</p>
      </div>
    
  </div>

</body>
</html>
