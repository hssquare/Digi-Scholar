<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Lender Management</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <style>
    * { 
      box-sizing: border-box; 
      margin:0; 
      padding:0; 
    }
    
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
      min-height: 100vh;
      padding: 30px 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
      animation: bgShift 15s ease infinite;
      background-size: 400% 400%;
      color: #f0f8ff;
    }
    
    @keyframes bgShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }
    
    .header {
      text-align: center;
      margin-bottom: 30px;
      width: 100%;
      max-width: 1200px;
      padding: 20px;
      border-radius: 16px;
      background: rgba(255, 255, 255, 0.05);
      backdrop-filter: blur(10px);
      border: 1px solid rgba(255, 255, 255, 0.1);
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
    }
    
    h1 {
      font-size: 2.8rem;
      margin-bottom: 10px;
      background: linear-gradient(90deg, #00d2ff, #3a7bd5);
      -webkit-background-clip: text;
      color: transparent;
      animation: fadeIn 1s ease;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 15px;
    }
    
    .subtitle {
      font-size: 1.1rem;
      color: #a0d2ff;
      margin-bottom: 20px;
      max-width: 800px;
      margin: 0 auto 25px;
      line-height: 1.6;
    }
    
    .stats {
      display: flex;
      justify-content: center;
      gap: 30px;
      margin-top: 20px;
      flex-wrap: wrap;
    }
    
    .stat-card {
      background: linear-gradient(145deg, rgba(20, 30, 48, 0.7), rgba(36, 59, 85, 0.7));
      border-radius: 12px;
      padding: 15px 25px;
      min-width: 180px;
      text-align: center;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
    }
    
    .stat-value {
      font-size: 2.2rem;
      font-weight: 700;
      color: #00d2ff;
      margin-bottom: 5px;
    }
    
    .stat-label {
      font-size: 0.9rem;
      color: #89c2ef;
      text-transform: uppercase;
      letter-spacing: 1px;
    }
    
    @keyframes fadeIn {
      from { opacity:0; transform:translateY(-20px); }
      to   { opacity:1; transform:translateY(0);     }
    }
    
    .lender-container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
      gap: 25px;
      width: 100%;
      max-width: 1200px;
      animation: slideUp 1s ease;
    }
    
    @keyframes slideUp {
      from { opacity:0; transform:translateY(30px); }
      to   { opacity:1; transform:translateY(0);     }
    }
    
    .card {
      background: linear-gradient(145deg, rgba(20, 30, 48, 0.7), rgba(36, 59, 85, 0.7));
      border-radius: 16px;
      padding: 25px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
      transition: all 0.4s ease;
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(8px);
    }
    
    .card::before {
      content:'';
      position: absolute; 
      top:0; 
      left:0;
      width:100%; 
      height:5px;
      background: linear-gradient(90deg,#00d2ff, #3a7bd5);
      transform: scaleX(0); 
      transform-origin:left;
      transition: transform 0.5s ease-in-out;
      z-index:2;
    }
    
    .card::after {
      content:'\f19c';
      font-family:'Font Awesome 6 Free'; 
      font-weight:900;
      position:absolute; 
      top:15px; 
      right:20px;
      font-size:3.5rem; 
      color:rgba(58, 123, 213, 0.1);
      z-index:-1; 
      transition:transform 0.4s,color 0.4s;
    }
    
    .card:hover {
      transform: translateY(-8px);
      box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
      border-color: rgba(0, 210, 255, 0.2);
    }
    
    .card:hover::before { 
      transform: scaleX(1); 
    }
    
    .card:hover::after {
      transform: rotate(15deg) scale(1.1);
      color: rgba(58, 123, 213, 0.15);
    }
    
    .card h2 {
      font-size:1.4rem; 
      margin-bottom:15px; 
      color:#00d2ff;
      display:flex; 
      align-items:center; 
      gap:10px;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
      padding-bottom: 12px;
    }
    
    .card .lender-id {
      background: rgba(0, 210, 255, 0.15);
      padding: 3px 10px;
      border-radius: 20px;
      font-size: 0.9rem;
      color: #a0f0ff;
    }
    
    .card .detail {
      font-size:1rem; 
      margin:12px 0; 
      color:#d0e9ff;
      display:flex; 
      align-items:center; 
      gap:12px;
    }
    
    .card i {
      color:#5ab0ff; 
      width:24px; 
      text-align:center;
      transition:color .3s,transform .3s;
      font-size: 1.1rem;
    }
    
    .card:hover i {
      color:#00d2ff; 
      transform:scale(1.2);
    }
    
    .card .actions {
      display: flex;
      gap: 12px;
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }
    
    .action-btn {
      flex: 1;
      padding: 8px 15px;
      border-radius: 8px;
      border: none;
      background: rgba(255, 255, 255, 0.1);
      color: #a0d2ff;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    
    .action-btn.edit:hover {
      background: linear-gradient(90deg, rgba(0, 210, 255, 0.3), rgba(58, 123, 213, 0.3));
      color: #00d2ff;
      box-shadow: 0 0 15px rgba(0, 210, 255, 0.2);
    }
    
    .action-btn.delete:hover {
      background: linear-gradient(90deg, rgba(255, 71, 87, 0.3), rgba(255, 99, 132, 0.3));
      color: #ff99aa;
      box-shadow: 0 0 15px rgba(255, 71, 87, 0.2);
    }
    
    .footer {
      margin-top: 40px;
      color: #89c2ef;
      font-size: 0.9rem;
      text-align: center;
      padding: 20px;
      max-width: 1200px;
      width: 100%;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }
  </style>
</head>
<body>

  <div class="header">
    <h1><i class="fas fa-hand-holding-usd"></i> Lender Management</h1>
    <p class="subtitle">Manage your financial partners efficiently. Update lender details, track lending activities, and maintain strong financial relationships.</p>
    
    <div class="stats">
      <div class="stat-card">
        <div class="stat-value">24</div>
        <div class="stat-label">Active Lenders</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">$2.4M</div>
        <div class="stat-label">Total Capital</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">8.2%</div>
        <div class="stat-label">Avg. ROI</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">97%</div>
        <div class="stat-label">Satisfaction</div>
      </div>
    </div>
  </div>

  <div class="lender-container">
    <%
      try {
        // Simulating database connection and data retrieval
        // In a real application, this would connect to your actual database
        // and fetch lender data instead of student data
        
        // Mock lender data
        String[][] lenders = {
          {"L001", "Global Investments", "New York", "contact@globalinvest.com"},
          {"L002", "Capital Partners", "London", "info@capitalpartners.co.uk"},
          {"L003", "Wealth Management Inc", "Singapore", "support@wealthmgmt.com"},
          {"L004", "Financial Horizon", "San Francisco", "admin@finhorizon.com"},
          {"L005", "Equity First", "Hong Kong", "contact@equityfirst.hk"},
          {"L006", "Venture Lenders", "Boston", "info@venturelenders.com"}
        };
        
        for(String[] lender : lenders) {
          String id = lender[0];
          String name = lender[1];
          String area = lender[2];
          String email = lender[3];
    %>
      <div class="card">
        <h2><i class="fas fa-building"></i> <%= name %> <span class="lender-id"><%= id %></span></h2>
        
        <div class="detail">
          <i class="fas fa-id-card"></i>
          <div>
            <div class="label">Contact ID</div>
            <div class="value"><%= id %></div>
          </div>
        </div>
        
        <div class="detail">
          <i class="fas fa-user-tie"></i>
          <div>
            <div class="label">Organization</div>
            <div class="value"><%= name %></div>
          </div>
        </div>
        
        <div class="detail">
          <i class="fas fa-map-marker-alt"></i>
          <div>
            <div class="label">Area</div>
            <div class="value"><%= area %></div>
          </div>
        </div>
        
        <div class="detail">
          <i class="fas fa-envelope"></i>
          <div>
            <div class="label">Email</div>
            <div class="value"><%= email %></div>
          </div>
        </div>
        
        <div class="actions">
          <button class="action-btn edit"><i class="fas fa-edit"></i> Edit</button>
          <button class="action-btn delete"><i class="fas fa-trash-alt"></i> Delete</button>
        </div>
      </div>
    <%
        }
      } catch(Exception e) {
        e.printStackTrace();
    %>
      <div class="card">
        <h2>Error Loading Data</h2>
        <div class="detail">Please check database connection</div>
      </div>
    <% } %>
  </div>

  <div class="footer">
    <p>Lender Management System &copy; 2023 | Secure Financial Platform</p>
    <p><i class="fas fa-shield-alt"></i> All data is encrypted and securely stored</p>
  </div>

</body>
</html>