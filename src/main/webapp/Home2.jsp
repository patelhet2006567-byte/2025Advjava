<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Home - My Project</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(to right, #4facfe, #00f2fe);
      color: white;
      margin: 0;
      height: 100vh;
    }

    nav {
      display: flex;
      justify-content: flex-end;
      background-color: rgba(255, 255, 255, 0.1);
      padding: 15px 30px;
      position: fixed;
      width: 100%;
      top: 0;
      box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
    }

    nav button {
      margin-left: 20px;
      padding: 10px 20px;
      font-size: 16px;
      background-color: white;
      color: #4facfe;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    nav button:hover {
      background-color: #e0e0e0;
    }

    .main-content {
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      height: 100vh;
      padding-top: 70px;
      text-align: center;
    }

    .main-content h1 {
      font-size: 3rem;
      margin-bottom: 10px;
    }

    .main-content p {
      font-size: 1.2rem;
      margin-bottom: 30px;
    }
  </style>
</head>
<body>

  <nav>
    <button onclick="window.location.href='login.html'">Login</button>
    <button onclick="logout()">Logout</button>
  </nav>

  <div class="main-content">
    <h1>Welcome to My Project</h1>
    <p>Your gateway to simple navigation</p>
  </div>

  <script>
    function logout() {
      // Simulate session logout (optional: clear tokens, etc.)
      sessionStorage.clear();
      localStorage.removeItem('authToken'); // if used
      // Redirect to login page
      window.location.href = 'login.html';
    }
  </script>

</body>
</html>