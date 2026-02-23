package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import model.Order;
import util.DBConnection;

public class OrderDAO {

    // GET PENDING ORDERS
    public List<Order> getPendingOrders() {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE status = 'PENDING' ORDER BY order_time ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderList;
    }

    // GET LAST PREPARED ORDER
    public Order getLastPreparedOrder() {
        Order order = null;
        String sql = "SELECT * FROM orders WHERE status = 'PREPARED' ORDER BY prepared_time DESC LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                order = extractOrderFromResultSet(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    // MARK ORDER AS PREPARED
    public boolean markAsPrepared(int orderId) {
        boolean status = false;
        String sql = "UPDATE orders SET status = 'PREPARED', prepared_time = NOW() WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);
            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // ADD NEW ORDER
    public boolean addOrder(Order order) {
        boolean status = false;
        String sql = "INSERT INTO orders(order_number, food_id, food_name, quantity, total_price, prep_time, customer_name, customer_phone) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, order.getOrderNumber());
            ps.setInt(2, order.getFoodId());
            ps.setString(3, order.getFoodName());
            ps.setInt(4, order.getQuantity());
            ps.setDouble(5, order.getTotalPrice());
            ps.setInt(6, order.getPrepTime());
            ps.setString(7, order.getCustomerName());
            ps.setString(8, order.getCustomerPhone());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // GET ORDER BY ID
    public Order getOrderById(int id) {
        Order order = null;
        String sql = "SELECT * FROM orders WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                order = extractOrderFromResultSet(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    // GET ALL ORDERS
    public List<Order> getAllOrders() {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Order order = extractOrderFromResultSet(rs);
                orderList.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderList;
    }

    // GENERATE ORDER NUMBER
    public String generateOrderNumber() {
        String orderNumber = "ORD001";
        String sql = "SELECT order_number FROM orders ORDER BY id DESC LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                String lastOrderNumber = rs.getString("order_number");
                int num = Integer.parseInt(lastOrderNumber.substring(3)) + 1;
                orderNumber = String.format("ORD%03d", num);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderNumber;
    }

    // Helper method to extract Order from ResultSet
    private Order extractOrderFromResultSet(ResultSet rs) throws Exception {
        Order order = new Order();
        order.setId(rs.getInt("id"));
        order.setOrderNumber(rs.getString("order_number"));
        order.setFoodId(rs.getInt("food_id"));
        order.setFoodName(rs.getString("food_name"));
        order.setQuantity(rs.getInt("quantity"));
        order.setTotalPrice(rs.getDouble("total_price"));
        order.setPrepTime(rs.getInt("prep_time"));
        order.setStatus(rs.getString("status"));
        order.setOrderTime(rs.getTimestamp("order_time"));
        order.setPreparedTime(rs.getTimestamp("prepared_time"));
        order.setCustomerName(rs.getString("customer_name"));
        order.setCustomerPhone(rs.getString("customer_phone"));
        return order;
    }
}