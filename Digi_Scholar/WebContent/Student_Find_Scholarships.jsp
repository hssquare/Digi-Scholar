<%@ page import="java.sql.*" %>
<%@ page import="Digi_Scholar.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Available Scholarships</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <style>
    * { box-sizing: border-box; margin:0; padding:0; }
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #30cfd0, #330867);
      min-height: 100vh;
      padding: 40px 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
      animation: bgMove 15s ease infinite;
    }
    @keyframes bgMove {
      0%,100% { background-position: 0% 50%; }
      50%      { background-position: 100% 50%; }
    }
    h1 {
      font-size: 2.8rem;
      margin-bottom: 30px;
      background: linear-gradient(90deg, #ff9a9e, #fad0c4);
      -webkit-background-clip: text;
      color: transparent;
      animation: headerFade 1s ease;
      text-align: center;
    }
    @keyframes headerFade {
      from { opacity: 0; transform: translateY(-20px); }
      to   { opacity: 1; transform: translateY(0);     }
    }
    .scholarship-container {
      display: grid;
      grid-template-columns: repeat(auto-fit,minmax(300px,1fr));
      gap: 25px;
      width: 100%;
      max-width: 1200px;
      animation: listSlide 1s ease;
    }
    @keyframes listSlide {
      from { opacity:0; transform:translateY(30px); }
      to   { opacity:1; transform:translateY(0);    }
    }
    .card {
      background: #fff;
      border-radius: 12px;
      padding: 20px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.15);
      position: relative;
      overflow: hidden;
      transition: transform .3s, box-shadow .3s;
    }
    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 20px 35px rgba(0,0,0,0.25);
    }
    .card::before {
      content:'';
      position:absolute; top:0; left:0;
      width:100%; height:4px;
      background: linear-gradient(90deg,#ff9a9e,#fad0c4);
      transform: scaleX(0); transform-origin:left;
      transition: transform .5s ease;
      z-index:2;
    }
    .card:hover::before {
      transform: scaleX(1);
    }
    .card h2 {
      font-size:1.4rem; margin-bottom:12px; color:#333;
      display:flex; align-items:center; gap:8px;
    }
    .card p {
      font-size:.95rem; margin:6px 0; color:#555;
      display:flex; align-items:center; gap:8px;
    }
    .card i {
      color:#888; width:20px; text-align:center;
      transition: color .3s, transform .3s;
    }
    .card:hover i {
      color:#ff9a9e; transform: scale(1.2);
    }
    .apply-btn {
      display: inline-flex;
      align-items: center;
      gap:6px;
      margin-top:15px;
      padding:10px 16px;
      background: linear-gradient(90deg,#ff9a9e,#fad0c4);
      color:#fff;
      border:none;
      border-radius:8px;
      font-weight:600;
      cursor:pointer;
      transition: transform .2s, box-shadow .2s;
    }
    .apply-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

  <h1><i class="fas fa-search-dollar"></i> Available Scholarships</h1>

  <div class="scholarship-container">
    <%
      try {
        Connection con = DbConnection.connect();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM scholarships");
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
          String title       = rs.getString("title");
          String eligibility = rs.getString("eligibility");
          String amount      = rs.getString("amount");
          String deadline    = rs.getString("deadline");
    %>
      <div class="card">
        <h2><i class="fas fa-graduation-cap"></i> <%= title %></h2>
        <p><i class="fas fa-check-circle"></i> Eligibility: <%= eligibility %></p>
        <p><i class="fas fa-rupee-sign"></i> Amount: ₹<%= amount %></p>
        <p><i class="fas fa-calendar-alt"></i> Deadline: <%= deadline %></p>
        <button class="apply-btn"><i class="fas fa-paper-plane"></i> Apply Now</button>
      </div>
    <%
        }
      } catch(Exception e) {
        e.printStackTrace();
    %>
      <div class="card">
        <p>Error loading scholarships.</p>
      </div>
    <% } %>
  </div>

</body>
</html>
