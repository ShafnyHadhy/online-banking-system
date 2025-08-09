<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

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
      color: var(--cambridge-blue);
      padding-bottom: 1rem;
    }

    .sidebar-link {
      padding: 12px 20px;
      display: flex;
      align-items: center;
      gap: 10px;
      color: #ffffffcc;
      transition: background-color 0.3s;
    }

    .sidebar-link:hover {
      background-color: var(--myrtle-blue);
      color: white;
    }

    header {
      background-color: white;
      color: var(--midnight-green);
      border-bottom: 1px solid #e5e7eb;
    }

    .logout-button {
      background-color: var(--midnight-green);
      color: white;
    }

    .logout-button:hover {
      background-color: var(--myrtle-blue);
    }

    .profile-img {
      border: 2px solid var(--midnight-green);
    }

    .main-content {
      padding: 2rem;
      background-color: #f9fafb;
    }

    .offer-card {
      background-color: white;
      border: 1px solid #e5e7eb;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 2rem;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
      width: 80%;
    }

    .offer-card h2 {
      color: var(--midnight-green);
      font-size: 1.2rem;
      margin-bottom: 1rem;
    }

    .offer-detail {
      margin: 6px 0;
      color: #374151;
    }

    .action-buttons {
      margin-top: 1rem;
      display: flex;
      gap: 1rem;
    }

    .action-buttons a input[type="button"] {
      background-color: var(--midnight-green);
      color: white;
      padding: 10px 16px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      font-size: 14px;
      transition: background-color 0.3s;
    }

    .action-buttons a input[type="button"]:hover {
      background-color: var(--myrtle-blue);
    }
  </style>
</head>

<body class="h-screen flex overflow-hidden">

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
        <li class="sidebar-link"><a href="updateCategory.jsp" class="flex items-center w-full"><i class="fas fa-edit"></i> Update Bill Categories</a></li>
      </ul>
    </nav>
  </aside>

  <!-- Main Section -->
  <div class="flex-1 flex flex-col">
    <!-- Header -->
    <header class="flex justify-between items-center px-6 py-4">
      <div class="text-xl font-semibold">Manage Offers</div>
      <div class="flex items-center space-x-4">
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

    <!-- Content -->
    <main class="main-content flex flex-col items-center">

      <c:forEach var="offers" items="${offDetails}">
        <c:set var="id" value="${offers.id}" />
        <c:set var="title" value="${offers.title}" />
        <c:set var="descrip" value="${offers.description}" />
        <c:set var="startD" value="${offers.startDate}" />
        <c:set var="endD" value="${offers.endDate}" />

        <div class="offer-card">
          <h2>Offer ID: ${id}</h2>
          <p class="offer-detail"><strong>Title:</strong> ${title}</p>
          <p class="offer-detail"><strong>Description:</strong> ${descrip}</p>
          <p class="offer-detail"><strong>Start Date:</strong> ${startD}</p>
          <p class="offer-detail"><strong>End Date:</strong> ${endD}</p>

          <div class="action-buttons">
            <c:url value="updateOffer.jsp" var="offupdate">
              <c:param name="id" value="${id}" />
              <c:param name="title" value="${title}" />
              <c:param name="descrip" value="${descrip}" />
              <c:param name="startD" value="${startD}" />
              <c:param name="endD" value="${endD}" />
            </c:url>
            <a href="${offupdate}"><input type="button" value="Update Data"></a>

            <c:url value="deleteoffer.jsp" var="offdelete">
              <c:param name="id" value="${id}" />
              <c:param name="title" value="${title}" />
              <c:param name="description" value="${descrip}" />
              <c:param name="startdate" value="${startD}" />
              <c:param name="enddate" value="${endD}" />
            </c:url>
            <a href="${offdelete}"><input type="button" value="Delete Data"></a>
          </div>
        </div>

      </c:forEach>
    </main>
  </div>
</body>
</html>
