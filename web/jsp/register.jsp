<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>OceanView Resort - Register</title>

    <style>

        body{
            margin:0;
            font-family:Segoe UI;
            background:linear-gradient(135deg,#08143a,#0A194A);
            color:#D4AF37;
        }

        .container{
            width:400px;
            margin:80px auto;
            background:#0f215e;
            padding:30px;
            border-radius:12px;
            box-shadow:0 0 20px rgba(0,0,0,0.5);
        }

        h2{
            text-align:center;
        }

        input{
            width:100%;
            padding:12px;
            margin:10px 0;
            border:none;
            border-radius:6px;
        }

        button{
            width:100%;
            padding:12px;
            background:#D4AF37;
            border:none;
            font-weight:bold;
            cursor:pointer;
            border-radius:6px;
        }

        button:hover{
            background:#ffd700;
        }

        .error{
            color:#ff4d4d;
            text-align:center;
        }

        .success{
            color:#90ee90;
            text-align:center;
        }

        a{
            color:#D4AF37;
            text-decoration:none;
        }

        .footer{
            text-align:center;
            margin-top:15px;
        }

    </style>
</head>

<body>

<div class="container">

    <h2>OceanView Resort Registration</h2>

    <% if(request.getAttribute("error")!=null){ %>
    <div class="error"><%=request.getAttribute("error")%></div>
    <% } %>

    <form action="<%=request.getContextPath()%>/register" method="post">

        <input type="text" name="firstName"
               placeholder="First Name" required>

        <input type="text" name="lastName"
               placeholder="Last Name" required>

        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="text" name="phone"
               placeholder="Phone Number (10 digits)"
               pattern="[0-9]{10}" required>

        <input type="password" name="password"
               placeholder="Password (min 6 chars)"
               minlength="6" required>

        <button type="submit">Create Account</button>

    </form>

    <div class="footer">
        Already registered?
        <a href="login.jsp">Login</a>
    </div>

</div>

</body>
</html>