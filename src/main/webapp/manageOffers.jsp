<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Manage Offers</title>
  
  <link rel="icon" type="image/png" href="https://th.bing.com/th/id/OIP.9UxLDa1Bs5rtZ7j5n2quJAHaNK?cb=iwp1&pid=ImgDet&w=182&h=322&c=7" />
  <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
  <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet" />

  <style>
    :root {
      --midnight-green: #104F55;
      --myrtle-blue: #32746D;
      --cambridge-blue: #9EC5AB;
      --dark-green: #01200F;
      --night: #011502;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f9fafb;
    }

    aside {
      background-color: var(--midnight-green);
      color: white;
    }

    .sidebar-header {
      font-size: 1.75rem;
      font-weight: bold;
      padding-bottom: 1rem;
      color: var(--cambridge-blue);
    }

    .sidebar-link {
      padding: 12px 20px;
      display: flex;
      align-items: center;
      gap: 10px;
      transition: background-color 0.3s;
      color: #ffffffcc;
    }

    .sidebar-link:hover {
      background-color: var(--myrtle-blue);
      color: #ffffff;
    }

    header {
      background-color: #ffffff;
      color: var(--midnight-green);
      border-bottom: 1px solid #e5e7eb;
    }

    .profile-img {
      border: 2px solid var(--midnight-green);
    }

    .logout-button {
      background-color: var(--midnight-green);
      color: white;
    }

    .logout-button:hover {
      background-color: var(--myrtle-blue);
    }

    .main-content {
      background-color: var(--cambridge-blue);
      min-height: 100vh;
    }

    .container {
      background-color: #ffffff;
      border: 1px solid #e5e7eb;
      border-radius: 12px;
      padding: 30px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
      width: 90%;
      max-width: 1200px;
      margin: 2rem auto;
    }

    h1 {
      color: var(--midnight-green);
      margin-bottom: 20px;
      font-size: 1.75rem;
      font-weight: 600;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }

    th, td {
      padding: 12px;
      border: 1px solid #ddd;
      text-align: center;
    }

    th {
      background-color: var(--midnight-green);
      color: white;
    }

    tr:hover {
      background-color: #f1f5f9;
    }

    .btn {
      background-color: var(--midnight-green);
      color: white;
      padding: 10px 20px;
      border-radius: 5px;
      font-weight: 500;
      text-decoration: none;
      margin: 10px;
      display: inline-block;
      transition: background-color 0.3s ease;
    }

    .btn:hover {
      background-color: var(--myrtle-blue);
    }
  </style>
</head>

<body class="min-h-screen flex overflow-auto">

  <!-- Sidebar -->
  <aside class="w-64 p-6 shadow-lg flex flex-col">
    <div class="sidebar-header">Admin Panel</div>
    <nav class="flex-1 mt-4">
      <ul>
        <li class="sidebar-link"><a href="home.jsp" class="flex items-center w-full"><i class="fas fa-home"></i> Home</a></li>
        <li class="sidebar-link"><a href="admin.jsp" class="flex items-center w-full"><i class="fas fa-users"></i> Dashboard</a></li>
        <li class="sidebar-link"><a href="manageOffers.jsp" class="flex items-center w-full"><i class="fas fa-tags"></i> Manage Offers</a></li>
        <li class="sidebar-link"><a href="viewloggedaccounts" class="flex items-center w-full"><i class="fas fa-user-clock"></i> View Logged Users</a></li>
        <li class="sidebar-link"><a href="viewaccounts" class="flex items-center w-full"><i class="fas fa-user-cog"></i> Manage Accounts</a></li>
        <li class="sidebar-link"><a href="updateCategory.jsp" class="flex items-center w-full"><i class="fas fa-layer-group"></i> Update Bill Categories</a></li>
      </ul>
    </nav>
  </aside>

  <!-- Main Content -->
  <div class="flex-1 flex flex-col">

    <!-- Header -->
    <header class="flex justify-between items-center px-6 py-4">
      <div class="text-xl font-semibold">Manage Offers</div>
      <div class="flex items-center space-x-5">
        <div class="text-right">
          <div class="font-medium text-gray-800">Administrator</div>
          <div class="text-sm text-gray-500">iBank.</div>
        </div>
        <img src="images/user.png" alt="Admin Profile" class="w-10 h-10 rounded-full profile-img" />
        <button class="logout-button px-4 py-2 rounded flex items-center">
          <i class="fas fa-sign-out-alt mr-2"></i> Logout
        </button>
      </div>
    </header>

    <!-- Page Content -->
    <main class="main-content p-6">
      <div class="container">
        <h1>Our Latest Offers</h1>
        <table>
          <tr>
            <th>Offer ID</th>
            <th>Offer Title</th>
            <th>Description</th>
            <th>Start Date</th>
            <th>End Date</th>
          </tr>

          <%
            String url = "jdbc:mysql://localhost:3306/online_banking_system_db";
            String user = "root";
            String password = "Shamhd@2002";

            try {
              Class.forName("com.mysql.jdbc.Driver");
              Connection con = DriverManager.getConnection(url, user, password);
              Statement stmt = con.createStatement();
              ResultSet rs = stmt.executeQuery("SELECT * FROM offers");

              while (rs.next()) {
          %>
          <tr>
            <td><%= rs.getInt("offer_id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><%= rs.getDate("start_date") %></td>
            <td><%= rs.getDate("end_date") %></td>
          </tr>
          <%
              }
              con.close();
            } catch(Exception e) {
              out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
            }
          %>
        </table>

        <div class="mt-6 flex justify-center flex-wrap gap-4">
          <a href="offerInsert.jsp" class="btn">Create Offer</a>
          <a href="offers.jsp" class="btn">Edit Offer</a>
        </div>
      </div>
    </main>
  </div>
</body>
</html>
