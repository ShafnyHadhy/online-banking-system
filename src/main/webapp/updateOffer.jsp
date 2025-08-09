<%@ page import="java.sql.Date" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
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

    .form-container {
      background-color: white;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
      width: 100%;
      max-width: 600px;
    }

    .form-container label {
      font-weight: 600;
      display: block;
      margin-top: 10px;
    }

    .form-container input[type="text"],
    .form-container input[type="date"] {
      width: 100%;
      padding: 10px;
      margin-top: 5px;
      border: 1px solid #d1d5db;
      border-radius: 6px;
    }

    .form-container input[type="submit"] {
      background-color: var(--midnight-green);
      color: white;
      padding: 12px 24px;
      margin-top: 20px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      font-weight: 600;
    }

    .form-container input[type="submit"]:hover {
      background-color: var(--myrtle-blue);
    }
  </style>
</head>

<body class="min-screen flex overflow-auto">

  <!-- Sidebar -->
  <aside class="w-64 p-6 shadow-lg flex flex-col">
    <div class="sidebar-header">Admin Panel</div>
    <nav class="flex-1 mt-4">
      <ul>
        <li class="sidebar-link"><a href="home.jsp" class="flex items-center w-full"><i class="fas fa-home"></i> Home</a></li>
        <li class="sidebar-link"><a href="manageOffers.jsp" class="flex items-center w-full"><i class="fas fa-tags"></i> Manage Offers</a></li>
        <li class="sidebar-link"><a href="manageUsers.jsp" class="flex items-center w-full"><i class="fas fa-users"></i> View Users</a></li>
        <li class="sidebar-link"><a href="viewloggedaccounts" class="flex items-center w-full"><i class="fas fa-user-clock"></i> View Logged Users</a></li>
        <li class="sidebar-link"><a href="viewaccounts" class="flex items-center w-full"><i class="fas fa-user-cog"></i> Manage Accounts</a></li>
        <li class="sidebar-link"><a href="updateCategory.jsp" class="flex items-center w-full"><i class="fas fa-edit"></i> Update Bill Categories</a></li>
      </ul>
    </nav>
  </aside>

  <!-- Main Area -->
  <div class="flex-1 flex flex-col">

    <!-- Header -->
    <header class="flex justify-between items-center px-6 py-4">
      <div class="text-xl font-semibold">Manage Offers</div>
      <div class="flex items-center space-x-5">
        <div class="text-right">
          <div class="font-medium">Administrator</div>
          <div class="text-xs text-gray-500">iBank.</div>
        </div>
        <img src="images/user.png" alt="Admin Profile" class="w-10 h-10 rounded-full profile-img" />
        <button class="logout-button px-4 py-2 rounded flex items-center text-sm">
          <i class="fas fa-sign-out-alt mr-2"></i> Logout
        </button>
      </div>
    </header>

    <!-- Content -->
    <main class="p-8 main-content flex flex-col items-center">
      <div class="form-container">
        <%
            String id = request.getParameter("id"); 
            String title = request.getParameter("title");
            String description = request.getParameter("descrip");

            Date startDate = null;
            Date endDate = null;

            String startDateStr = request.getParameter("startD");
            String endDateStr = request.getParameter("endD");

            if (startDateStr != null && !startDateStr.trim().isEmpty()) {
                startDate = Date.valueOf(startDateStr);
            }

            if (endDateStr != null && !endDateStr.trim().isEmpty()) {
                endDate = Date.valueOf(endDateStr);
            }
        %>

        <form action="updateoffer" method="post">
          <label>Offer ID</label>
          <input type="text" name="offerid" value="<%=id%>" readonly>

          <label>Title</label>
          <input type="text" name="title" value="<%=title%>">

          <label>Description</label>
          <input type="text" name="descript" value="<%=description%>">

          <label>Start Date</label>
          <input type="date" name="startd" value="<%=startDate%>">

          <label>End Date</label>
          <input type="date" name="endd" value="<%=endDate%>">

          <input type="submit" name="submit" value="Update">
        </form>
      </div>
    </main>
  </div>
</body>
</html>
