<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>OceanView Resort Login</title>

  <style>

    html, body {
      margin: 0;
      padding: 0;
      font-family: 'Georgia', serif;

      background: url('../images/h4.jpg') center center / cover no-repeat;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }


    .error-popup {
      position: fixed;
      top: -120px;
      left: 50%;
      transform: translateX(-50%);
      min-width: 350px;
      background: linear-gradient(135deg, #8B0000, #B22222);
      color: #fff;
      padding: 18px 25px;
      border-radius: 12px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.6);
      display: flex;
      align-items: center;
      gap: 15px;
      z-index: 2000;
      opacity: 0;
      transition: all 0.6s cubic-bezier(.68,-0.55,.27,1.55);
      backdrop-filter: blur(6px);
    }

    .error-popup.show {
      top: 40px;
      opacity: 1;
    }

    .error-icon {
      font-size: 22px;
      font-weight: bold;
    }

    .error-message {
      flex: 1;
      font-size: 15px;
      font-weight: 500;
    }

    .error-progress {
      position: absolute;
      bottom: 0;
      left: 0;
      height: 4px;
      width: 100%;
      background: rgba(255,255,255,0.4);
      animation: shrink 4s linear forwards;
      border-radius: 0 0 12px 12px;
    }

    @keyframes shrink {
      from { width: 100%; }
      to { width: 0%; }
    }



    .navbar {
      position: relative;
      width: 100%;
      height: 90px;
      background: linear-gradient(135deg, #F5E1A4, #E6C97D);
      display: flex;
      justify-content: center;
      align-items: center;
      box-shadow: 0 4px 10px rgba(0,0,0,0.25);
      z-index: 999;
    }

    .navbar .navbar-brand img {
      height: 70px;
      transition: transform 0.3s ease, filter 0.3s ease;
    }

    .navbar .navbar-brand:hover img {
      transform: scale(1.1);
      filter: drop-shadow(0 0 6px #001f5c);
    }


    .card {
      width: 400px;
      margin: 100px auto;
      background: linear-gradient(145deg, rgba(255, 255, 255, 0.95), rgba(212, 175, 55, 0.05));
      padding: 40px 30px;
      border-radius: 16px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5), 0 0 15px rgba(212, 175, 55, 0.4);
      text-align: center;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 15px 40px rgba(0,0,0,0.6), 0 0 25px rgba(212,175,55,0.6);
    }

    .card h2 {
      font-family: Georgia, serif;
      font-weight: 900;
      color: #0A194A;
      text-shadow: 0 0 5px rgba(212,175,55,0.7);
      margin-bottom: 30px;
      letter-spacing: 1px;
    }

    input {
      width: 100%;
      padding: 14px 12px;
      margin: 12px 0;
      border: 1px solid #D4AF37;
      border-radius: 8px;
      font-size: 16px;
      transition: all 0.3s ease;
    }

    input:focus {
      outline: none;
      border-color: #FFD700;
      box-shadow: 0 0 8px rgba(212,175,55,0.7);
    }

    input::placeholder {
      color: #0A194A;
      font-weight: bold;
    }

    button {
      width: 100%;
      padding: 14px;
      margin-top: 15px;
      background: linear-gradient(135deg, #D4AF37, #FFD700);
      color: #0A194A;
      font-weight: bold;
      font-size: 16px;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 5px 15px rgba(212,175,55,0.4);
    }

    button:hover {
      background: linear-gradient(135deg, #FFD700, #FFFACD);
      transform: scale(1.05);
      box-shadow: 0 8px 20px rgba(212,175,55,0.6);
    }


    .register-link {
      display: block;
      margin-top: 15px;
      font-size: 14px;
      color: #0A194A;
      text-decoration: none;
      font-weight: bold;
      transition: color 0.3s ease;
    }

    .register-link:hover {
      color: #FFD700;
    }

    @media(max-width: 480px){
      .card {
        width: 90%;
        margin: 50px auto;
        padding: 30px 20px;
      }
    }


    footer {
      background: #0A194A;
      color: #D4AF37;
      padding: 30px 20px;
      font-family: Georgia, "Times New Roman", serif;
    }

    footer .footer-container {
      position: relative;
      max-width: 1200px;
      margin: 0 auto;
      text-align: center;
    }

    footer .footer-left {
      display: inline-block;
    }

    footer .footer-right {
      position: absolute;
      right: 20px;
      top: 50%;
      transform: translateY(-50%);
      display: flex;
      gap: 15px;
    }

    footer .footer-right a.social img {
      width: 28px;
      height: 28px;
      display: block;
      transition: transform 0.3s ease, filter 0.3s ease;
    }

    footer .footer-right a.social:hover img {
      transform: scale(1.2);
      filter: drop-shadow(0 0 5px #ffd700);
    }

    @media(max-width: 768px){
      footer .footer-container {
        flex-direction: column;
        gap: 15px;
      }
      footer .footer-right {
        justify-content: center;
      }
    }
  </style>
</head>
<body>
<div id="errorPopup" class="error-popup">
  <div class="error-icon">⚠</div>
  <div class="error-message">
    Invalid credentials. Please check your email and password.
  </div>
  <div class="error-progress"></div>
</div>


<nav class="navbar">
  <a href="index.jsp" class="navbar-brand">
    <img src="../images/logo/lb.png" alt="OceanView Resort Logo" />
  </a>
</nav>


<div class="card">
  <h2>Login</h2>
  <form action="../login" method="post">
    <input type="email" name="email" placeholder="Email" required>
    <input type="password" name="password" placeholder="Password" required>
    <button>Login</button>
  </form>
  <a href="register.jsp" class="register-link">Don't have an account? Register</a>
</div>


<footer>
  <div class="footer-container">
    <div class="footer-left">
      <p>&copy; 2026 OceanView Resort. All rights reserved.</p>
      <p>Contact: info@oceanviewlk.com | +94 11 123 4567</p>
    </div>
    <div class="footer-right">
      <a href="https://www.facebook.com" class="social">
        <img src="../images/sm/fb.png" alt="Facebook" />
      </a>
      <a href="https://www.instagram.com" class="social">
        <img src="../images/sm/ig.png" alt="Instagram" />
      </a>
      <a href="https://www.google.com/maps" class="social">
        <img src="../images/sm/loc.png" alt="Maps" />
      </a>
      <a href="https://www.tiktok.com" class="social">
        <img src="../images/sm/tik.png" alt="TikTok" />
      </a>
    </div>
  </div>
</footer>
<script>
  const params = new URLSearchParams(window.location.search);
  const error = params.get("error");

  if (error === "invalid") {
    const popup = document.getElementById("errorPopup");


    setTimeout(() => {
      popup.classList.add("show");
    }, 200);


    setTimeout(() => {
      popup.classList.remove("show");
    }, 4200);


    window.history.replaceState({}, document.title, window.location.pathname);
  }
</script>

</body>
</html>