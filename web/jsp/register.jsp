<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>OceanView Resort - Register</title>

    <style>
        /* ===== GLOBAL ===== */
        html, body {
            margin: 0;
            padding: 0;
            font-family: 'Georgia', serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: url('../images/r1.jpg') center center / cover no-repeat;
        }

        /* ===== NAVBAR ===== */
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

        /* ===== REGISTRATION FORM ===== */
        .container {
            width: 450px;
            max-width: 90%;
            margin: 80px auto;
            background: linear-gradient(145deg, rgba(255,255,255,0.95), rgba(212,175,55,0.05));
            padding: 40px 40px; /* more padding on left/right */
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.6), 0 0 20px rgba(212,175,55,0.4);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .container:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 45px rgba(0,0,0,0.7), 0 0 25px rgba(212,175,55,0.5);
        }

        .container h2 {
            font-weight: 900;
            color: #0A194A;
            text-shadow: 0 0 5px rgba(212,175,55,0.7);
            margin-bottom: 30px;
            letter-spacing: 1px;
            text-align: center;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        input, button {
            width: 100%;
            box-sizing: border-box; /* ensures padding is included in width */
        }

        input {
            padding: 14px 16px; /* inner spacing for text */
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
            padding: 14px;
            margin-top: 10px;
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

        .footer-link {
            display: block;
            margin-top: 15px;
            font-size: 14px;
            color: #0A194A;
            font-weight: bold;
            text-decoration: none;
            transition: color 0.3s ease;
            text-align: center;
        }

        .footer-link:hover {
            color: #FFD700;
        }

        .error, .success {
            text-align: center;
            margin-bottom: 10px;
        }

        .error { color: #ff4d4d; }
        .success { color: #90ee90; }

        @media(max-width: 480px){
            .container {
                width: 90%;
                margin: 50px auto;
                padding: 30px 20px;
            }
        }

        /* ===== FOOTER ===== */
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

<!-- ===== NAVBAR ===== -->
<nav class="navbar">
    <a href="index.jsp" class="navbar-brand">
        <img src="../images/logo/lb.png" alt="OceanView Resort Logo" />
    </a>
</nav>

<!-- ===== REGISTRATION FORM ===== -->
<div class="container">
    <h2>OceanView Resort Registration</h2>

    <% if(request.getAttribute("error") != null){ %>
    <div class="error"><%=request.getAttribute("error")%></div>
    <% } %>

    <% if(request.getAttribute("success") != null){ %>
    <div class="success"><%=request.getAttribute("success")%></div>
    <% } %>

    <form action="<%=request.getContextPath()%>/register" method="post">
        <input type="text" name="firstName" placeholder="First Name" required>
        <input type="text" name="lastName" placeholder="Last Name" required>
        <input type="email" name="email" placeholder="Email Address" required>
        <input type="text" name="phone" placeholder="Phone Number (10 digits)" pattern="[0-9]{10}" required>
        <input type="password" name="password" placeholder="Password (min 6 chars)" minlength="6" required>
        <button type="submit">Create Account</button>
    </form>

    <a href="login.jsp" class="footer-link">Already registered? Login</a>
</div>

<!-- ===== FOOTER ===== -->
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

</body>
</html>