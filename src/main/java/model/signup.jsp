<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up | Student Canteen</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #ff9a3c, #ff3c6f);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background: #fff;
            width: 440px;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.25);
            text-align: center;
        }

        h2 {
            color: #ff3c6f;
            margin-bottom: 30px;
            font-size: 28px;
        }

        .form-box {
            width: 100%;
            max-width: 320px;
            margin: 0 auto;
        }

        .form-box input {
            width: 100%;
            padding: 14px 16px;
            margin-bottom: 16px;
            border-radius: 10px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        .signup-btn {
            width: 100%;
            padding: 14px;
            border-radius: 30px;
            background: #ff3c6f;
            color: white;
            font-weight: bold;
            border: none;
            cursor: pointer;
            margin-top: 10px;
        }

        .links {
            margin-top: 22px;
            font-size: 14px;
        }

        .links a {
            text-decoration: none;
            color: #ff3c6f;
            font-weight: 600;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Create Account</h2>

    <div class="form-box">
        <form action="signup" method="post">
            <input type="text" name="name" placeholder="Username" required />
            <input type="email" name="email" placeholder="Email address" required />
            <input type="password" name="password" placeholder="Password" required />
            <button class="signup-btn" type="submit">Sign Up</button>
        </form>

        <div class="links">
            Already have an account?
            <a href="login.jsp">Login</a>
        </div>
    </div>
</div>

</body>
</html>
