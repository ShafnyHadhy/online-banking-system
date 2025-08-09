<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin Dashboard</title>
  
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
    }

    .container h1 {
      color: var(--midnight-green);
    }

    .container p {
      color: #374151;
    }
  </style>
</head>

<body class="h-screen flex overflow-hidden">


  <aside class="w-64 p-6 shadow-lg flex flex-col">
    <div class="sidebar-header">Admin Panel</div>
    <nav class="flex-1 mt-4">
      <ul>
        <li class="sidebar-link"><a href="home.jsp" class="flex items-center w-full">
        	<i class="fas fa-home"></i> Home</a></li>
         <li class="sidebar-link">
        	<a href="admin.jsp" class="flex items-center w-full">
        	<i class="fas fa-users"></i> Dashboard</a></li>
        <li class="sidebar-link">
        	<a href="manageOffers.jsp" class="flex items-center w-full">
        	<i class="fas fa-tags"></i> Manage Offers</a></li>
        <li class="sidebar-link">
        	<a href="viewloggedaccounts" class="flex items-center w-full">
        	<i class="fas fa-user-clock"></i> View Logged Users</a></li>
        <li class="sidebar-link">
        	<a href="viewaccounts" class="flex items-center w-full">
        	<i class="fas fa-user-cog"></i> Manage Accounts</a></li>
        <li class="sidebar-link">
        	<a href="updateCategory.jsp" class="flex items-center w-full">
        	<i class="fas fa-user-cog"></i>Update Bill Categories</a></li>
      </ul>
    </nav>
  </aside>

  <div class="flex-1 flex flex-col">

    <header class="flex justify-between items-center px-6 py-4">
      <div class="text-xl font-semibold">Dashboard</div>
      <div class="flex items-center space-x-5">
        <div class="text-right">
          <div class="font-medium">Administrator</div>
          <div class="text-xs text-gray-500">iBank.</div>
        </div>
         <img src="images/user.png" alt="Admin Profile" class="w-10 h-10 rounded-full profile-img" />
        <a href="logout.jsp" class="logout-button px-4 py-2 rounded flex items-center text-sm">
  			<i class="fas fa-sign-out-alt mr-2"></i>Logout
		</a>
      </div>
    </header>

    <main class="p-8 main-content flex flex-col items-center">
      <div class="container w-full max-w-5xl">
        <h1 class="text-2xl font-bold mb-4">Welcome to the Admin Dashboard</h1>
        <p class="text-base leading-relaxed">
          This is your control panel. Use the sidebar to manage offers, users, accounts, and see recent activity. Everything you need is just one click away.
        </p>
      </div>
    </main>

  </div>

</body>
</html>
