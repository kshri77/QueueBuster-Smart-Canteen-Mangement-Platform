<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.OrderDAO" %>
<%
    String orderIdStr = request.getParameter("orderId");
    
    if (orderIdStr != null && !orderIdStr.isEmpty()) {
        try {
            int orderId = Integer.parseInt(orderIdStr);
            OrderDAO orderDAO = new OrderDAO();
            boolean success = orderDAO.markAsPrepared(orderId);
            
            if (success) {
                session.setAttribute("message", "Order marked as prepared!");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to update order!");
                session.setAttribute("messageType", "error");
            }
        } catch (Exception e) {
            session.setAttribute("message", "Error: " + e.getMessage());
            session.setAttribute("messageType", "error");
        }
    }
    
    response.sendRedirect("admin.jsp");
%>