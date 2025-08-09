<%@ page import="java.sql.Date" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Delete Offer - Admin Dashboard</title>
  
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
      padding: 2rem;
    }

    .container {
      background-color: #ffffff;
      border: 1px solid #e5e7eb;
      border-radius: 12px;
      padding: 30px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
      max-width: 600px;
      margin: 0 auto;
    }

    .container h1 {
      color: var(--midnight-green);
      font-size: 1.5rem;
      font-weight: bold;
      margin-bottom: 1.5rem;
    }

    .container label {
      display: block;
      margin: 12px 0 6px;
      font-weight: 600;
    }

    .container input[type="text"],
    .container input[type="date"] {
      width: 100%;
      padding: 10px;
      border: 1px solid var(--cambridge-blue);
      border-radius: 6px;
      background-color: #f9f9f9;
    }

    .container input[type="submit"] {
      margin-top: 20px;
      padding: 12px 25px;
      background-color: var(--midnight-green);
      color: white;
      border: none;
      border-radius: 5px;
      font-weight: 600;
      cursor: pointer;
      transition: background-color 0.3s;
    }

    .container input[type="submit"]:hover {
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
        <li class="sidebar-link"><a href="admin.jsp" class="flex items-center w-full"><i class="fas fa-users"></i> Dashboard</a></li>
        <li class="sidebar-link"><a href="manageOffers.jsp" class="flex items-center w-full"><i class="fas fa-tags"></i> Manage Offers</a></li>
        <li class="sidebar-link"><a href="viewloggedaccounts" class="flex items-center w-full"><i class="fas fa-user-clock"></i> View Logged Users</a></li>
        <li class="sidebar-link"><a href="viewaccounts" class="flex items-center w-full"><i class="fas fa-user-cog"></i> Manage Accounts</a></li>
        <li class="sidebar-link"><a href="updateCategory.jsp" class="flex items-center w-full"><i class="fas fa-folder-plus"></i> Update Bill Categories</a></li>
      </ul>
    </nav>
  </aside>

  <!-- Main Content -->
  <div class="flex-1 flex flex-col">

    <!-- Header -->
    <header class="flex justify-between items-center px-6 py-4">
      <div class="text-xl font-semibold">Delete Offer</div>
      <div class="flex items-center space-x-5">
        <div class="text-right">
          <div class="font-medium">Administrator</div>
          <div class="text-xs text-gray-500">iBank</div>
        </div>
        <img src="images/user.png" alt="Admin Profile" class="w-10 h-10 rounded-full profile-img" />
        <button class="logout-button px-4 py-2 rounded flex items-center">
          <i class="fas fa-sign-out-alt mr-2"></i> Logout
        </button>
      </div>
    </header>

    <!-- Delete Offer Form -->
    <main class="main-content">
      <div class="container">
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

        <h1>Confirm Offer Deletion</h1>
        <form action="deleteoffer" method="post" onsubmit="return confirmDelete();">
          <label>Offer ID</label>
          <input type="text" name="offerid" value="<%=id%>" readonly />

          <label>Title</label>
          <input type="text" name="title" value="<%=title%>" readonly />

          <label>Description</label>
          <input type="text" name="descript" value="<%=description%>" readonly />

          <label>Start Date</label>
          <input type="date" name="startd" value="<%=startDate%>" readonly />

          <label>End Date</label>
          <input type="date" name="endd" value="<%=endDate%>" readonly />

          <input type="submit" value="Delete Offer" />
        </form>
      </div>
    </main>
  </div>

  <script>
    function confirmDelete() {
      return confirm("Are you sure you want to delete this offer?");
    }
  </script>
</body>
</html>
