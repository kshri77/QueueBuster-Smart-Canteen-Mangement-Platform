<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Canteen System</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #ff9a3c, #ff3c6f);
            color: #fff;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .nav-buttons a {
            text-decoration: none;
            margin-left: 15px;
            padding: 10px 22px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .login-btn {
            color: #ff3c6f;
            background: #fff;
        }

        .signup-btn {
            color: #fff;
            border: 2px solid #fff;
            background: transparent;
        }

        .nav-buttons a:hover {
            transform: translateY(-2px);
            opacity: 0.9;
        }

        /* Hero Section */
        .hero {
            height: calc(100vh - 90px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 80px;
        }

        .hero-text {
            max-width: 520px;
        }

        .hero-text h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .hero-text p {
            font-size: 18px;
            line-height: 1.6;
            opacity: 0.95;
        }

        .hero .cta {
            margin-top: 40px;
        }

        .hero .cta a {
            text-decoration: none;
            padding: 14px 32px;
            background: #fff;
            color: #ff3c6f;
            border-radius: 30px;
            font-weight: bold;
            transition: 0.3s;
        }

        .hero .cta a:hover {
            transform: scale(1.05);
        }

       /* Circular Food Image (Bigger + Smooth Float) */
		.hero-image {
		    width: 420px;
		    height: 420px;
		    border-radius: 50%;
		    overflow: hidden;
		    background: rgba(255, 255, 255, 0.18);
		    box-shadow: 0 30px 50px rgba(0,0,0,0.4);
		    display: flex;
		    align-items: center;
		    justify-content: center;
		    animation: float 5s ease-in-out infinite;
		}
		
		.hero-image img {
		    width: 100%;
		    height: 100%;
		    object-fit: cover;
		}


        /* Responsive */
        @media (max-width: 900px) {
            .hero {
                flex-direction: column;
                text-align: center;
                padding: 40px 20px;
            }

            .hero-image {
                margin-top: 40px;
                width: 280px;
                height: 280px;
            }
        }
	        @keyframes float {
	    0% {
	        transform: translateY(0);
	    }
	    50% {
	        transform: translateY(-12px);
	    }
	    100% {
	        transform: translateY(0);
	    }
	}
        
    </style>
</head>

<body>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">QueueBuster</div>
        <div class="nav-buttons">
            <a href="login.jsp" class="login-btn">Login</a>
            <a href="signup.jsp" class="signup-btn">Sign Up</a>
        </div>
    </div>

    <!-- Hero Section -->
    <div class="hero">
        <div class="hero-text">
            <h1>QueueBuster<br>Smart Canteen</h1>
            <p>
                Skip long queues and enjoy fast, smart food ordering.
                Order meals, manage canteen services, and make campus dining effortless.
            </p>

            <div class="cta">
                <a href="signup.jsp">Get Started</a>
            </div>
        </div>

        <div class="hero-image">
            <img src="images/f1.jpg" alt="Food Image">
        </div>
    </div>

</body>
</html>
