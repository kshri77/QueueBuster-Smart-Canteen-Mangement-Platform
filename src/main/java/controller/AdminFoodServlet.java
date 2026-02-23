package controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import dao.FoodDAO;
import model.Food;

@WebServlet("/addFood")
public class AdminFoodServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get parameters from form (matching admin.jsp form field names)
            String name = request.getParameter("foodName");
            double price = Double.parseDouble(request.getParameter("price"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            int prepTime = Integer.parseInt(request.getParameter("prepTime"));

            // Create Food object
            Food food = new Food();
            food.setName(name);
            food.setPrice(price);
            food.setQuantity(quantity);
            food.setPrepTime(prepTime);

            // Add to database
            FoodDAO dao = new FoodDAO();
            boolean success = dao.addFood(food);

            // Set session message
            HttpSession session = request.getSession();
            if (success) {
                session.setAttribute("message", "Food item added successfully!");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to add food item!");
                session.setAttribute("messageType", "error");
            }

        } catch (NumberFormatException e) {
            HttpSession session = request.getSession();
            session.setAttribute("message", "Invalid input! Please check your values.");
            session.setAttribute("messageType", "error");
            e.printStackTrace();
        } catch (Exception e) {
            HttpSession session = request.getSession();
            session.setAttribute("message", "Error: " + e.getMessage());
            session.setAttribute("messageType", "error");
            e.printStackTrace();
        }

        response.sendRedirect("admin.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("admin.jsp");
    }
}