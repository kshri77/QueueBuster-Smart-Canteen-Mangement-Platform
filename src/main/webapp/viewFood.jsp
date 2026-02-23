<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="dao.FoodDAO" %>
<%@ page import="model.Food" %>

<%
    FoodDAO foodDAO = new FoodDAO();
    List<Food> foodItems = foodDAO.getAllFoods();
    
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    String searchQuery = request.getParameter("search");
    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
        foodItems = foodDAO.searchFoods(searchQuery);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Food - Queue Buster</title>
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

        .back-btn {
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 20px;
            border-radius: 10px;
            transition: all 0.3s ease;
            margin-right: 20px;
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .logo {
            color: white;
            font-size: 28px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 3px;
            display: flex;
            align-items: center;
        }

        .logo i {
            margin-right: 12px;
        }

        /* ========== MAIN CONTENT ========== */
        .main-content {
            margin-top: 70px;
            padding: 40px;
            max-width: 1400px;
            margin-left: auto;
            margin-right: auto;
        }

        /* ========== PAGE HEADER ========== */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .page-title {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .page-title h1 {
            color: #333;
            font-size: 32px;
        }

        .page-title i {
            color: #e94560;
            font-size: 36px;
        }

        .page-title p {
            color: #777;
            font-size: 14px;
            margin-top: 5px;
        }

        /* ========== SEARCH & ACTIONS ========== */
        .header-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            padding: 14px 20px 14px 50px;
            border: 2px solid #eee;
            border-radius: 15px;
            font-size: 15px;
            width: 300px;
            transition: all 0.3s ease;
            background: white;
        }

        .search-box input:focus {
            outline: none;
            border-color: #e94560;
            box-shadow: 0 5px 20px rgba(233, 69, 96, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
        }

        .search-box input:focus + i {
            color: #e94560;
        }

        .btn-add {
            background: linear-gradient(90deg, #e94560 0%, #ff6b6b 100%);
            color: white;
            padding: 14px 28px;
            border: none;
            border-radius: 15px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-add:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(233, 69, 96, 0.4);
        }

        /* ========== STATS BAR ========== */
        .stats-bar {
            display: flex;
            gap: 25px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px 35px;
            border-radius: 20px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 20px;
            border: 1px solid #eee;
            flex: 1;
            max-width: 280px;
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .stat-icon.primary {
            background: linear-gradient(135deg, #e94560 0%, #ff6b6b 100%);
            color: white;
        }

        .stat-icon.success {
            background: linear-gradient(135deg, #00b894 0%, #00cec9 100%);
            color: white;
        }

        .stat-icon.warning {
            background: linear-gradient(135deg, #fdcb6e 0%, #f39c12 100%);
            color: white;
        }

        .stat-info h3 {
            color: #333;
            font-size: 28px;
            font-weight: 700;
        }

        .stat-info p {
            color: #888;
            font-size: 14px;
        }

        /* ========== FOOD GRID ========== */
        .food-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
        }

        .food-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.06);
            border: 1px solid #eee;
            transition: all 0.3s ease;
        }

        .food-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.12);
            border-color: #e94560;
        }

        .food-card-header {
            background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
            padding: 25px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
        }

        .food-name {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .food-id {
            font-size: 12px;
            color: #aaa;
        }

        .food-price {
            background: linear-gradient(90deg, #00b894 0%, #00cec9 100%);
            color: white;
            padding: 10px 18px;
            border-radius: 12px;
            font-size: 18px;
            font-weight: 700;
        }

        .food-card-body {
            padding: 25px;
        }

        .food-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .detail-item {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .detail-icon {
            width: 45px;
            height: 45px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .detail-icon.qty {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .detail-icon.time {
            background: #fff3e0;
            color: #ef6c00;
        }

        .detail-info span {
            display: block;
        }

        .detail-info .label {
            font-size: 12px;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .detail-info .value {
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .food-card-footer {
            padding: 20px 25px;
            background: #fafafa;
            border-top: 1px solid #eee;
            display: flex;
            gap: 12px;
        }

        .btn-edit, .btn-delete {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s ease;
        }

        .btn-edit {
            background: #e3f2fd;
            color: #1976d2;
        }

        .btn-edit:hover {
            background: #1976d2;
            color: white;
        }

        .btn-delete {
            background: #ffebee;
            color: #d32f2f;
        }

        .btn-delete:hover {
            background: #d32f2f;
            color: white;
        }

        /* ========== EMPTY STATE ========== */
        .empty-state {
            text-align: center;
            padding: 80px 40px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
        }

        .empty-state i {
            font-size: 80px;
            color: #ddd;
            margin-bottom: 25px;
        }

        .empty-state h3 {
            color: #666;
            font-size: 24px;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #999;
            margin-bottom: 25px;
        }

        /* ========== TOAST ========== */
        .toast {
            position: fixed;
            bottom: 30px;
            right: 30px;
            padding: 18px 30px;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            display: none;
            z-index: 3000;
            color: white;
            font-weight: 500;
            animation: toastSlide 0.5s ease;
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

        /* ========== MODAL ========== */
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
        }

        .modal-close:hover {
            background: #e94560;
            color: white;
            transform: rotate(90deg);
        }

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

        .form-group input {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #eee;
            border-radius: 12px;
            background: #f8f9fa;
            color: #333;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #e94560;
            background: white;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-row .form-group {
            flex: 1;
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

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1024px) {
            .stats-bar {
                flex-wrap: wrap;
            }
            
            .stat-card {
                max-width: none;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                padding: 20px;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .header-actions {
                width: 100%;
                flex-direction: column;
            }
            
            .search-box input {
                width: 100%;
            }
            
            .btn-add {
                width: 100%;
                justify-content: center;
            }
            
            .food-grid {
                grid-template-columns: 1fr;
            }
            
            .food-details {
                grid-template-columns: 1fr;
            }
            
            .stats-bar {
                flex-direction: column;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <a href="admin.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i>
            Back
        </a>
        <div class="logo">
            <i class="fas fa-utensils"></i>
            Queue Buster
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Page Header -->
        <div class="page-header">
            <div class="page-title">
                <i class="fas fa-list-alt"></i>
                <div>
                    <h1>Food Menu</h1>
                    <p>Manage all food items in your menu</p>
                </div>
            </div>
            <div class="header-actions">
                <form class="search-box" method="GET" action="viewFood.jsp">
                    <input type="text" name="search" placeholder="Search food items..." 
                           value="<%= searchQuery != null ? searchQuery : "" %>">
                    <i class="fas fa-search"></i>
                </form>
                <button class="btn-add" onclick="openAddModal()">
                    <i class="fas fa-plus"></i>
                    Add Food
                </button>
            </div>
        </div>

        <!-- Stats Bar -->
        <div class="stats-bar">
            <div class="stat-card">
                <div class="stat-icon primary">
                    <i class="fas fa-hamburger"></i>
                </div>
                <div class="stat-info">
                    <h3><%= foodItems.size() %></h3>
                    <p>Total Items</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon success">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stat-info">
                    <h3><%= foodItems.stream().filter(f -> f.getQuantity() > 0).count() %></h3>
                    <p>Available</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon warning">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="stat-info">
                    <h3><%= foodItems.stream().filter(f -> f.getQuantity() <= 5).count() %></h3>
                    <p>Low Stock</p>
                </div>
            </div>
        </div>

        <!-- Food Grid -->
        <% if (foodItems.size() > 0) { %>
        <div class="food-grid">
            <% for (Food food : foodItems) { %>
            <div class="food-card">
                <div class="food-card-header">
                    <div>
                        <div class="food-name"><%= food.getName() %></div>
                        <div class="food-id">ID: #<%= food.getId() %></div>
                    </div>
                    <div class="food-price">$<%= String.format("%.2f", food.getPrice()) %></div>
                </div>
                <div class="food-card-body">
                    <div class="food-details">
                        <div class="detail-item">
                            <div class="detail-icon qty">
                                <i class="fas fa-boxes"></i>
                            </div>
                            <div class="detail-info">
                                <span class="label">Quantity</span>
                                <span class="value"><%= food.getQuantity() %></span>
                            </div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-icon time">
                                <i class="fas fa-clock"></i>
                            </div>
                            <div class="detail-info">
                                <span class="label">Prep Time</span>
                                <span class="value"><%= food.getPrepTime() %> mins</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="food-card-footer">
                    <button class="btn-edit" onclick="openEditModal(<%= food.getId() %>, '<%= food.getName() %>', <%= food.getPrice() %>, <%= food.getQuantity() %>, <%= food.getPrepTime() %>)">
                        <i class="fas fa-edit"></i>
                        Edit
                    </button>
                    <form action="deleteFood.jsp" method="POST" style="flex: 1;" onsubmit="return confirm('Are you sure you want to delete this item?')">
                        <input type="hidden" name="foodId" value="<%= food.getId() %>">
                        <button type="submit" class="btn-delete" style="width: 100%;">
                            <i class="fas fa-trash"></i>
                            Delete
                        </button>
                    </form>
                </div>
            </div>
            <% } %>
        </div>
        <% } else { %>
        <div class="empty-state">
            <i class="fas fa-utensils"></i>
            <h3>No Food Items Found</h3>
            <p>Start by adding some delicious items to your menu</p>
            <button class="btn-add" onclick="openAddModal()" style="display: inline-flex;">
                <i class="fas fa-plus"></i>
                Add First Item
            </button>
        </div>
        <% } %>
    </div>

    <!-- Add Food Modal -->
    <div class="modal-overlay" id="addModal">
        <div class="modal">
            <div class="modal-header">
                <h2><i class="fas fa-plus-circle"></i> Add New Food</h2>
                <button class="modal-close" onclick="closeAddModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form action="addFood.jsp" method="POST">
                <div class="form-group">
                    <label>Food Name</label>
                    <input type="text" name="foodName" placeholder="Enter food name" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Price ($)</label>
                        <input type="number" name="price" placeholder="0.00" step="0.01" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Quantity</label>
                        <input type="number" name="quantity" placeholder="0" min="0" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Preparation Time (minutes)</label>
                    <input type="number" name="prepTime" placeholder="Minutes" min="1" required>
                </div>
                <button type="submit" class="btn-submit">
                    <i class="fas fa-plus"></i> Add Food Item
                </button>
            </form>
        </div>
    </div>

    <!-- Edit Food Modal -->
    <div class="modal-overlay" id="editModal">
        <div class="modal">
            <div class="modal-header">
                <h2><i class="fas fa-edit"></i> Edit Food Item</h2>
                <button class="modal-close" onclick="closeEditModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form action="updateFood.jsp" method="POST">
                <input type="hidden" name="foodId" id="editFoodId">
                <div class="form-group">
                    <label>Food Name</label>
                    <input type="text" name="foodName" id="editFoodName" placeholder="Enter food name" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Price ($)</label>
                        <input type="number" name="price" id="editPrice" placeholder="0.00" step="0.01" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Quantity</label>
                        <input type="number" name="quantity" id="editQuantity" placeholder="0" min="0" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Preparation Time (minutes)</label>
                    <input type="number" name="prepTime" id="editPrepTime" placeholder="Minutes" min="1" required>
                </div>
                <button type="submit" class="btn-submit">
                    <i class="fas fa-save"></i> Update Food Item
                </button>
            </form>
        </div>
    </div>

    <!-- Toast -->
    <% if (message != null && !message.isEmpty()) { %>
    <div class="toast <%= messageType %> show" id="toast">
        <i class="fas fa-<%= "success".equals(messageType) ? "check-circle" : "exclamation-circle" %>"></i>
        <%= message %>
    </div>
    <% } %>

    <script>
        // Add Modal
        function openAddModal() {
            document.getElementById('addModal').classList.add('active');
        }

        function closeAddModal() {
            document.getElementById('addModal').classList.remove('active');
        }

        // Edit Modal
        function openEditModal(id, name, price, quantity, prepTime) {
            document.getElementById('editFoodId').value = id;
            document.getElementById('editFoodName').value = name;
            document.getElementById('editPrice').value = price;
            document.getElementById('editQuantity').value = quantity;
            document.getElementById('editPrepTime').value = prepTime;
            document.getElementById('editModal').classList.add('active');
        }

        function closeEditModal() {
            document.getElementById('editModal').classList.remove('active');
        }

        // Close modals on outside click
        document.querySelectorAll('.modal-overlay').forEach(modal => {
            modal.addEventListener('click', function(e) {
                if (e.target === this) {
                    this.classList.remove('active');
                }
            });
        });

        // Close modals with Escape key
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                closeAddModal();
                closeEditModal();
            }
        });

        // Hide toast after 4 seconds
        const toast = document.getElementById('toast');
        if (toast) {
            setTimeout(() => toast.classList.remove('show'), 4000);
        }
    </script>
</body>
</html>