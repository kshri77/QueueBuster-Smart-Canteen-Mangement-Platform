<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>QueueBuster | Dashboard</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: "Segoe UI", sans-serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #ff9a3c, #ff3c6f);
        }

        /* Navbar */
        .navbar {
            padding: 22px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: #fff;
        }

        .brand {
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .user {
            font-size: 14px;
            opacity: 0.9;
        }

        /* Content */
        .container {
            padding: 40px 60px;
        }

        .title {
            color: #fff;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .subtitle {
            color: rgba(255,255,255,0.9);
            margin-bottom: 35px;
        }

        /* Food Grid */
        .food-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }

        .food-card {
            background: rgba(255,255,255,0.95);
            border-radius: 22px;
            padding: 25px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
            transition: all 0.35s ease;
            position: relative;
            overflow: hidden;
        }

        .food-card::before {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(255,154,60,0.2), rgba(255,60,111,0.25));
            opacity: 0;
            transition: 0.35s;
        }

        .food-card:hover::before {
            opacity: 1;
        }

        .food-card:hover {
            transform: translateY(-10px) scale(1.02);
        }

        .food-name {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 6px;
        }

        .price {
            font-size: 18px;
            font-weight: bold;
            color: #ff3c6f;
            margin-bottom: 10px;
        }

        .meta {
            font-size: 14px;
            color: #555;
            margin-bottom: 6px;
        }

        .queue {
            font-size: 14px;
            margin-bottom: 18px;
        }

        .queue span {
            font-weight: 700;
            color: #ff3c6f;
        }

        .order-btn {
            width: 100%;
            padding: 14px;
            border-radius: 30px;
            border: none;
            background: linear-gradient(135deg, #ff9a3c, #ff3c6f);
            color: #fff;
            font-weight: 700;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
            position: relative;
            z-index: 1;
        }

        .order-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 10px 20px rgba(255,60,111,0.4);
        }

        /* Badge */
        .badge {
            position: absolute;
            top: 18px;
            right: 18px;
            background: linear-gradient(135deg, #ff9a3c, #ff3c6f);
            color: #fff;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <div class="brand">🍽️ QueueBuster</div>
    <div class="user">Smart Canteen Dashboard</div>
</div>

<div class="container">
    <div class="title">Available Food</div>
    <div class="subtitle">
        Live menu with real-time queue status – skip the wait, order smart.
    </div>

    <div class="food-grid">

        <%
            Connection con = DBConnection.getConnection();
            String sql =
                "SELECT f.id, f.name, f.price, f.available_qty, " +
                "(SELECT COUNT(*) FROM orders o WHERE o.food_id = f.id AND o.status='WAITING') AS queue_count " +
                "FROM food f";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
        %>

        <div class="food-card">
            <div class="badge">Live</div>

            <div class="food-name"><%= rs.getString("name") %></div>
            <div class="price">₹ <%= rs.getDouble("price") %></div>

            <div class="meta">Available Quantity: <b><%= rs.getInt("available_qty") %></b></div>
            <div class="queue">Current Queue: <span><%= rs.getInt("queue_count") %></span></div>

            <form action="order" method="post">
                <input type="hidden" name="foodId" value="<%= rs.getInt("id") %>">
                <button class="order-btn">Join Queue</button>
            </form>
        </div>

        <%
            }
            con.close();
        %>

    </div>
</div>

</body>
</html>
