<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.FoodDAO" %>

<%
    String foodIdStr = request.getParameter("foodId");
    
    try {
        int foodId = Integer.parseInt(foodIdStr);
        
        FoodDAO foodDAO = new FoodDAO();
        boolean success = foodDAO.deleteFood(foodId);
        
        if (success) {
            session.setAttribute("message", "Food item deleted successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to delete food item.");
            session.setAttribute("messageType", "error");
        }
    } catch (Exception e) {
        session.setAttribute("message", "Error: " + e.getMessage());
        session.setAttribute("messageType", "error");
    }
    
    response.sendRedirect("viewFood.jsp");
%>