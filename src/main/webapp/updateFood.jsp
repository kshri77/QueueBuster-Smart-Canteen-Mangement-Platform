<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.FoodDAO" %>
<%@ page import="model.Food" %>

<%
    String foodIdStr = request.getParameter("foodId");
    String foodName = request.getParameter("foodName");
    String priceStr = request.getParameter("price");
    String quantityStr = request.getParameter("quantity");
    String prepTimeStr = request.getParameter("prepTime");
    
    try {
        int foodId = Integer.parseInt(foodIdStr);
        double price = Double.parseDouble(priceStr);
        int quantity = Integer.parseInt(quantityStr);
        int prepTime = Integer.parseInt(prepTimeStr);
        
        Food food = new Food();
        food.setId(foodId);
        food.setName(foodName);
        food.setPrice(price);
        food.setQuantity(quantity);
        food.setPrepTime(prepTime);
        
        FoodDAO foodDAO = new FoodDAO();
        boolean success = foodDAO.updateFood(food);
        
        if (success) {
            session.setAttribute("message", "Food item updated successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to update food item.");
            session.setAttribute("messageType", "error");
        }
    } catch (Exception e) {
        session.setAttribute("message", "Error: " + e.getMessage());
        session.setAttribute("messageType", "error");
    }
    
    response.sendRedirect("viewFood.jsp");
%>