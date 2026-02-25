<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="model.Food" %>
<%@ page import="model.Order" %>

<%
    // Get data from DAO
    FoodDAO foodDAO = new FoodDAO();
    OrderDAO orderDAO = new OrderDAO();
    
    List<Order> orders = orderDAO.getPendingOrders();
    Order preparedOrder = orderDAO.getLastPreparedOrder();
    int totalFoodItems = foodDAO.getTotalCount();
    
    // Check for messages
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Clear messages after reading
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    SimpleDateFormat timeFormat = new SimpleDateFormat("hh:mm a");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Queue Buster - Admin Panel</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: #f5f7fa;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* ========== NAVBAR ========== */
        .navbar {
            background: linear-gradient(90deg, #e94560 0%, #ff6b6b 100%);
            padding: 15px 30px;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 20px rgba(233, 69, 96, 0.3);
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
        }

        .hamburger {
            cursor: pointer;
            padding: 10px;
            margin-right: 20px;
            border-radius: 8px;
            transition: all 0.3s ease;
            background: none;
            border: none;
        }

        .hamburger:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .hamburger span {
            display: block;
            width: 28px;
            height: 3px;
            background: white;
            margin: 6px 0;
            border-radius: 3px;
            transition: all 0.3s ease;
        }

        .hamburger.active span:nth-child(1) {
            transform: rotate(45deg) translate(6px, 6px);
        }

        .hamburger.active span:nth-child(2) {
            opacity: 0;
        }

        .hamburger.active span:nth-child(3) {
            transform: rotate(-45deg) translate(7px, -7px);
        }

        .logo {
            color: white;
            font-size: 28px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 3px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
            display: flex;
            align-items: center;
        }

        .logo i {
            margin-right: 12px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .navbar-right {
            margin-left: auto;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .navbar-time {
            color: white;
            font-size: 14px;
            opacity: 0.9;
        }

        /* ========== OVERLAY ========== */
        .overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
            z-index: 998;
        }

        .overlay.active {
            opacity: 1;
            visibility: visible;
        }

        /* ========== SIDE MENU ========== */
        .side-menu {
            position: fixed;
            top: 70px;
            left: -300px;
            width: 300px;
            height: calc(100vh - 70px);
            background: #ffffff;
            box-shadow: 5px 0 30px rgba(0, 0, 0, 0.15);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            z-index: 999;
            border-right: 3px solid #e94560;
            overflow-y: auto;
        }

        .side-menu.active {
            left: 0;
        }

        .menu-header {
            padding: 30px 25px;
            border-bottom: 1px solid #eee;
            background: linear-gradient(135deg, #fff5f6 0%, #ffffff 100%);
        }

        .menu-header h3 {
            color: #e94560;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .menu-items {
            padding: 20px 15px;
        }

        .menu-item {
            display: flex;
            align-items: center;
            padding: 18px 25px;
            margin: 8px 0;
            color: #333;
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s ease;
            cursor: pointer;
            background: #f8f9fa;
            border: 1px solid transparent;
        }

        .menu-item:hover {
            background: linear-gradient(90deg, #e94560 0%, #ff6b6b 100%);
            color: white;
            transform: translateX(10px);
            border-color: #ff6b6b;
            box-shadow: 0 5px 20px rgba(233, 69, 96, 0.3);
        }

        .menu-item:hover i {
            color: white;
        }

        .menu-item i {
            font-size: 20px;
            margin-right: 15px;
            width: 30px;
            text-align: center;
            color: #e94560;
            transition: all 0.3s ease;
        }

        .menu-item span {
            font-size: 16px;
            font-weight: 500;
        }

        .menu-item.logout {
            margin-top: 30px;
            background: #fff5f5;
            border-color: #ffcccc;
        }

        .menu-item.logout i {
            color: #ff4757;
        }

        .menu-item.logout:hover {
            background: linear-gradient(90deg, #ff4757 0%, #ff6b81 100%);
        }

        /* ========== MAIN CONTENT ========== */
        .main-content {
            margin-top: 70px;
            padding: 30px;
            min-height: calc(100vh - 70px);
            position: relative;
        }

        /* ========== PREPARED ORDER - TOP RIGHT ========== */
        .prepared-order {
            position: fixed;
            top: 90px;
            right: 20px;
            background: linear-gradient(135deg, #00b894 0%, #00cec9 100%);
            padding: 20px 25px;
            border-radius: 20px;
            color: white;
            box-shadow: 0 10px 40px rgba(0, 184, 148, 0.4);
            z-index: 100;
            min-width: 280px;
            animation: slideInRight 0.5s ease;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(100px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .prepared-order .checkmark {
            position: absolute;
            top: -12px;
            right: -12px;
            background: #fff;
            color: #00b894;
            width: 45px;
            height: 45px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            animation: bounce 1s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .prepared-order h3 {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 8px;
            opacity: 0.9;
            display: flex;
            align-items: center;
        }

        .status-indicator {
            width: 10px;
            height: 10px;
            background: #fff;
            border-radius: 50%;
            margin-right: 8px;
            animation: blink 1s infinite;
        }

        @keyframes blink {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.3; }
        }

        .prepared-order .order-name {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .prepared-order .order-info {
            font-size: 13px;
            opacity: 0.85;
        }

        /* ========== QUEUE SECTION ========== */
        .queue-header {
            text-align: center;
            margin-bottom: 30px;
            padding-right: 300px;
        }

        .queue-header h1 {
            color: #333;
            font-size: 32px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .queue-header h1 i {
            color: #e94560;
        }

        .queue-header p {
            color: #777;
            font-size: 16px;
        }

        .queue-stats {
            display: flex;
            justify-content: center;
            gap: 60px;
            margin-top: 25px;
        }

        .stat-item {
            text-align: center;
            background: white;
            padding: 25px 40px;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid #eee;
        }

        .stat-number {
            color: #e94560;
            font-size: 42px;
            font-weight: 700;
        }

        .stat-label {
            color: #777;
            font-size: 14px;
            margin-top: 5px;
        }

        /* ========== CURVED PATH CONTAINER ========== */
        .queue-container {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            padding-right: 320px;
            min-height: 55vh;
        }

        .curved-path {
            position: relative;
            width: 100%;
            max-width: 950px;
            height: 480px;
            background: white;
            border-radius: 30px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.08);
            border: 1px solid #eee;
            padding: 20px;
        }

        .path-svg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
        }

        .path-line {
            fill: none;
            stroke: url(#pathGradient);
            stroke-width: 5;
            stroke-linecap: round;
            stroke-dasharray: 12 8;
            animation: dashMove 1.5s linear infinite;
        }

        @keyframes dashMove {
            to {
                stroke-dashoffset: -20;
            }
        }

        /* ========== ORDER CARDS ========== */
        .order-card {
            position: absolute;
            background: white;
            padding: 18px 22px;
            border-radius: 18px;
            color: #333;
            min-width: 200px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.12);
            transform: translateX(-50%) translateY(-50%);
            transition: all 0.3s ease;
            cursor: pointer;
            z-index: 10;
            border: 2px solid #eee;
        }

        .order-card:hover {
            transform: translateX(-50%) translateY(-50%) scale(1.08);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.18);
            z-index: 20;
            border-color: #e94560;
        }

        .order-card .order-number {
            background: linear-gradient(90deg, #e94560 0%, #ff6b6b 100%);
            color: white;
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 11px;
            display: inline-block;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .order-card .food-name {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .order-card .order-time {
            font-size: 13px;
            color: #888;
        }

        .order-card .prep-time {
            margin-top: 12px;
            padding-top: 12px;
            border-top: 1px solid #eee;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
        }

        .order-card .prep-time i {
            color: #e94560;
        }

        .order-card .mark-done {
            margin-top: 12px;
            background: linear-gradient(90deg, #00b894 0%, #00cec9 100%);
            border: none;
            color: white;
            padding: 10px 18px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.3s ease;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .order-card .mark-done:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(0, 184, 148, 0.4);
        }

        /* Card Accent Colors */
        .order-card.card-1 { border-left: 4px solid #f093fb; }
        .order-card.card-2 { border-left: 4px solid #4facfe; }
        .order-card.card-3 { border-left: 4px solid #43e97b; }
        .order-card.card-4 { border-left: 4px solid #fa709a; }
        .order-card.card-5 { border-left: 4px solid #a18cd1; }

        /* No Orders Message */
        .no-orders {
            text-align: center;
            color: #999;
            padding: 80px;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        .no-orders i {
            font-size: 80px;
            margin-bottom: 20px;
            color: #ddd;
        }

        .no-orders h3 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #666;
        }

        .no-orders p {
            color: #999;
        }

        /* ========== ADD FOOD MODAL ========== */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.6);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 2000;
            backdrop-filter: blur(5px);
        }

        .modal-overlay.active {
            display: flex;
        }

        .modal {
            background: white;
            padding: 35px 40px;
            border-radius: 25px;
            width: 480px;
            max-width: 95%;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 25px 80px rgba(0, 0, 0, 0.25);
            border-top: 4px solid #e94560;
            animation: modalSlideIn 0.4s ease;
        }

        @keyframes modalSlideIn {
            from {
                opacity: 0;
                transform: scale(0.8) translateY(-50px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }

        .modal-header h2 {
            color: #333;
            font-size: 22px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .modal-header h2 i {
            color: #e94560;
        }

        .modal-close {
            background: #f8f9fa;
            border: none;
            color: #e94560;
            font-size: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            padding: 10px;
            border-radius: 10px;
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-close:hover {
            background: #e94560;
            color: white;
            transform: rotate(90deg);
        }

        /* ========== FORM STYLES ========== */
        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            color: #e94560;
            margin-bottom: 10px;
            font-weight: 600;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #eee;
            border-radius: 12px;
            background: #f8f9fa;
            color: #333;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #e94560;
            background: white;
            box-shadow: 0 0 20px rgba(233, 69, 96, 0.1);
        }

        .form-group input::placeholder {
            color: #aaa;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #ccc;
        }

        .input-icon input {
            padding-left: 45px;
        }

        .input-icon input:focus + i,
        .input-icon input:focus ~ i {
            color: #e94560;
        }

        .btn-submit {
            width: 100%;
            padding: 16px;
            background: linear-gradient(90deg, #e94560 0%, #ff6b6b 100%);
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 2px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-top: 15px;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(233, 69, 96, 0.4);
        }

        /* ========== TOAST NOTIFICATION ========== */
        .toast {
            position: fixed;
            bottom: 30px;
            right: 30px;
            padding: 18px 30px;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            display: none;
            z-index: 3000;
            animation: toastSlide 0.5s ease;
            color: white;
            font-weight: 500;
        }

        .toast.success {
            background: linear-gradient(90deg, #00b894 0%, #00cec9 100%);
        }

        .toast.error {
            background: linear-gradient(90deg, #ff4757 0%, #ff6b81 100%);
        }

        .toast.show {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        @keyframes toastSlide {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1200px) {
            .queue-header {
                padding-right: 0;
            }
            
            .queue-container {
                padding-right: 20px;
            }
            
            .prepared-order {
                position: relative;
                top: 0;
                right: 0;
                margin: 20px auto;
                max-width: 320px;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                padding: 12px 20px;
            }
            
            .logo {
                font-size: 18px;
                letter-spacing: 1px;
            }
            
            .logo span {
                display: none;
            }
            
            .curved-path {
                height: 550px;
            }
            
            .order-card {
                min-width: 160px;
                padding: 15px;
            }
            
            .order-card .food-name {
                font-size: 15px;
            }
            
            .modal {
                padding: 25px;
                margin: 15px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            
            .queue-stats {
                flex-direction: column;
                gap: 15px;
            }
            
            .stat-item {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <button class="hamburger" id="hamburger" onclick="toggleMenu()">
            <span></span>
            <span></span>
            <span></span>
        </button>
        <div class="logo">
            <i class="fas fa-utensils"></i>
            <span>Queue Buster</span>
        </div>
        <div class="navbar-right">
            <div class="navbar-time" id="currentTime"></div>
        </div>
    </nav>

    <!-- Overlay -->
    <div class="overlay" id="overlay" onclick="toggleMenu()"></div>

    <!-- Side Menu -->
    <div class="side-menu" id="sideMenu">
        <div class="menu-header">
            <h3>Admin Menu</h3>
        </div>
        <div class="menu-items">
            <div class="menu-item" onclick="openAddFoodModal()">
                <i class="fas fa-plus-circle"></i>
                <span>Add Food</span>
            </div>
            <a href="viewFood.jsp" class="menu-item">
                <i class="fas fa-eye"></i>
                <span>View Food</span>
            </a>
            <a href="admin.jsp" class="menu-item">
                <i class="fas fa-sync-alt"></i>
                <span>Refresh Queue</span>
            </a>
            <a href="logout.jsp" class="menu-item logout" onclick="return confirm('Are you sure you want to logout?')">
                <i class="fas fa-sign-out-alt"></i>
                <span>Logout</span>
            </a>
        </div>
    </div>

    <!-- Prepared Order - Top Right Corner -->
    <% if (preparedOrder != null) { %>
    <div class="prepared-order" id="preparedOrder">
        <div class="checkmark">
            <i class="fas fa-check"></i>
        </div>
        <h3><span class="status-indicator"></span>Just Prepared</h3>
        <div class="order-name"><%= preparedOrder.getFoodName() %></div>
        <div class="order-info">
            Order <%= preparedOrder.getOrderNumber() %> • Ready for pickup
        </div>
    </div>
    <% } else { %>
    <div class="prepared-order" id="preparedOrder" style="background: linear-gradient(135deg, #a29bfe 0%, #6c5ce7 100%);">
        <div class="checkmark" style="color: #6c5ce7;">
            <i class="fas fa-clock"></i>
        </div>
        <h3><span class="status-indicator"></span>Status</h3>
        <div class="order-name">Waiting...</div>
        <div class="order-info">No orders prepared yet</div>
    </div>
    <% } %>

    <!-- Main Content -->
    <div class="main-content">
        <div class="queue-header">
            <h1><i class="fas fa-stream"></i> Order Queue</h1>
            <p>Track all orders in real-time as they move through preparation</p>
            <div class="queue-stats">
                <div class="stat-item">
                    <div class="stat-number"><%= orders.size() %></div>
                    <div class="stat-label">Orders in Queue</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number"><%= totalFoodItems %></div>
                    <div class="stat-label">Menu Items</div>
                </div>
            </div>
        </div>

        <div class="queue-container">
            <div class="curved-path">
                <!-- SVG Curved Path -->
                <svg class="path-svg" viewBox="0 0 900 480" preserveAspectRatio="xMidYMid meet">
                    <defs>
                        <linearGradient id="pathGradient" x1="0%" y1="0%" x2="100%" y2="0%">
                            <stop offset="0%" style="stop-color:#e94560"/>
                            <stop offset="50%" style="stop-color:#ff6b6b"/>
                            <stop offset="100%" style="stop-color:#00cec9"/>
                        </linearGradient>
                    </defs>
                    <path class="path-line" d="M 50 120 
                        Q 180 300, 320 200 
                        T 520 160 
                        Q 650 100, 720 240 
                        T 860 140"/>
                </svg>

                <!-- Order Cards -->
                <% if (orders.size() > 0) { 
                    int[][] positions = {
                        {10, 26}, {30, 48}, {50, 36}, {70, 52}, {88, 30}
                    };
                    String[] cardClasses = {"card-1", "card-2", "card-3", "card-4", "card-5"};
                    
                    int cardIndex = 0;
                    for (Order order : orders) {
                        if (cardIndex >= 5) break;
                        int leftPos = positions[cardIndex][0];
                        int topPos = positions[cardIndex][1];
                        String cardClass = cardClasses[cardIndex];
                %>
                <div class="order-card <%= cardClass %>" style="left: <%= leftPos %>%; top: <%= topPos %>%;">
                    <div class="order-number"><%= order.getOrderNumber() %></div>
                    <div class="food-name"><%= order.getFoodName() != null ? order.getFoodName() : "Unknown" %></div>
                    <div class="order-time">
                        <i class="far fa-clock"></i>
                        <%= order.getOrderTime() != null ? timeFormat.format(order.getOrderTime()) : "" %>
                    </div>
                    <div class="prep-time">
                        <i class="fas fa-hourglass-half"></i> <%= order.getPrepTime() %> mins prep time
                    </div>
                    <form action="markPrepared.jsp" method="POST" style="margin: 0;">
                        <input type="hidden" name="orderId" value="<%= order.getId() %>">
                        <button type="submit" class="mark-done">
                            <i class="fas fa-check"></i> Mark Prepared
                        </button>
                    </form>
                </div>
                <% 
                        cardIndex++;
                    }
                } else { %>
                <div class="no-orders">
                    <i class="fas fa-inbox"></i>
                    <h3>No Orders in Queue</h3>
                    <p>New orders will appear here automatically</p>
                </div>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Add Food Modal -->
    <div class="modal-overlay" id="addFoodModal">
        <div class="modal">
            <div class="modal-header">
                <h2><i class="fas fa-plus-circle"></i> Add New Food</h2>
                <button class="modal-close" onclick="closeAddFoodModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form action="addFood.jsp" method="POST" id="addFoodForm">
                <div class="form-group">
                    <label><i class="fas fa-hamburger"></i> Food Name</label>
                    <div class="input-icon">
                        <i class="fas fa-utensils"></i>
                        <input type="text" name="foodName" id="foodName" placeholder="Enter food name" required>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label><i class="fas fa-dollar-sign"></i> Price ($)</label>
                        <input type="number" name="price" id="price" placeholder="0.00" step="0.01" min="0" required>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-boxes"></i> Quantity</label>
                        <input type="number" name="quantity" id="quantity" placeholder="0" min="0" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-clock"></i> Preparation Time (minutes)</label>
                    <input type="number" name="prepTime" id="prepTime" placeholder="Enter prep time in minutes" min="1" required>
                </div>
                
                <button type="submit" class="btn-submit">
                    <i class="fas fa-plus"></i> Add Food Item
                </button>
            </form>
        </div>
    </div>

    <!-- Toast Notification -->
    <% if (message != null && !message.isEmpty()) { %>
    <div class="toast <%= messageType %> show" id="toast">
        <% if ("success".equals(messageType)) { %>
            <i class="fas fa-check-circle"></i>
        <% } else { %>
            <i class="fas fa-exclamation-circle"></i>
        <% } %>
        <%= message %>
    </div>
    <% } %>

    <script>
        // Toggle Side Menu
        function toggleMenu() {
            const sideMenu = document.getElementById('sideMenu');
            const overlay = document.getElementById('overlay');
            const hamburger = document.getElementById('hamburger');
            
            sideMenu.classList.toggle('active');
            overlay.classList.toggle('active');
            hamburger.classList.toggle('active');
        }

        // Add Food Modal
        function openAddFoodModal() {
            document.getElementById('addFoodModal').classList.add('active');
            toggleMenu();
        }

        function closeAddFoodModal() {
            document.getElementById('addFoodModal').classList.remove('active');
            document.getElementById('addFoodForm').reset();
        }

        // Close modals with Escape key
        document.addEventListener('keydown', function(event) {
            if (event.key === 'Escape') {
                closeAddFoodModal();
                
                const sideMenu = document.getElementById('sideMenu');
                if (sideMenu.classList.contains('active')) {
                    toggleMenu();
                }
            }
        });

        // Close modal when clicking outside
        document.getElementById('addFoodModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeAddFoodModal();
            }
        });

        // Update current time
        function updateTime() {
            const now = new Date();
            const options = { 
                weekday: 'short', 
                hour: '2-digit', 
                minute: '2-digit',
                hour12: true 
            };
            document.getElementById('currentTime').textContent = now.toLocaleString('en-US', options);
        }
        updateTime();
        setInterval(updateTime, 1000);

        // Hide toast after 4 seconds
        const toast = document.getElementById('toast');
        if (toast) {
            setTimeout(function() {
                toast.classList.remove('show');
            }, 4000);
        }

        // Auto refresh page every 30 seconds
        setTimeout(function() {
            location.reload();
        }, 30000);
    </script>
</body>
</html>