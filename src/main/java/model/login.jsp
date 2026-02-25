<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | Student Canteen</title>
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
            width: 420px;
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

        .login-btn {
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

        .google-btn {
            width: 100%;
            padding: 13px;
            margin-top: 18px;
            border-radius: 30px;
            border: 1px solid #ddd;
            background: white;
            font-weight: 600;
            cursor: pointer;
        }

        .links {
            display: flex;
            justify-content: space-between;
            margin-top: 22px;
            font-size: 14px;
        }

        .links a {
            text-decoration: none;
            color: #ff3c6f;
            font-weight: 600;
        }

        .msg {
            color: red;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Login</h2>

    <div class="form-box">
        <form action="login" method="post">
            <input type="email" name="email" placeholder="Email" required />
			<input type="password" name="password" placeholder="Password" required />

            <button class="login-btn" type="submit">Login</button>
        </form>

        <button class="google-btn" onclick="alert('Google Sign-In requires OAuth setup')">
            🔐 Sign in with Google
        </button>

        <div class="links">
            <a href="signup.jsp">Create account</a>
            <a href="forgotPassword.jsp">Forgot password?</a>
        </div>

        <div class="msg">${error}</div>
    </div>
</div>

</body>
</html>
