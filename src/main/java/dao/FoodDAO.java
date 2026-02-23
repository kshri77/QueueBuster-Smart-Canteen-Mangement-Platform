package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Food;
import util.DBConnection;

public class FoodDAO {

    // ADD FOOD
    public boolean addFood(Food food) {
        boolean status = false;
        String sql = "INSERT INTO food_items(name, price, quantity, prep_time) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, food.getName());
            ps.setDouble(2, food.getPrice());
            ps.setInt(3, food.getQuantity());
            ps.setInt(4, food.getPrepTime());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // GET ALL FOODS
    public List<Food> getAllFoods() {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM food_items ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Food food = new Food();
                food.setId(rs.getInt("id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setQuantity(rs.getInt("quantity"));
                food.setPrepTime(rs.getInt("prep_time"));
                foodList.add(food);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return foodList;
    }

    // GET FOOD BY ID
    public Food getFoodById(int id) {
        Food food = null;
        String sql = "SELECT * FROM food_items WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                food = new Food();
                food.setId(rs.getInt("id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setQuantity(rs.getInt("quantity"));
                food.setPrepTime(rs.getInt("prep_time"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return food;
    }

    // UPDATE FOOD
    public boolean updateFood(Food food) {
        boolean status = false;
        String sql = "UPDATE food_items SET name=?, price=?, quantity=?, prep_time=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, food.getName());
            ps.setDouble(2, food.getPrice());
            ps.setInt(3, food.getQuantity());
            ps.setInt(4, food.getPrepTime());
            ps.setInt(5, food.getId());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // DELETE FOOD
    public boolean deleteFood(int id) {
        boolean status = false;
        String sql = "DELETE FROM food_items WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // SEARCH FOODS
    public List<Food> searchFoods(String query) {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM food_items WHERE name LIKE ? ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + query + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food food = new Food();
                food.setId(rs.getInt("id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setQuantity(rs.getInt("quantity"));
                food.setPrepTime(rs.getInt("prep_time"));
                foodList.add(food);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return foodList;
    }

    // GET TOTAL COUNT
    public int getTotalCount() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM food_items";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    // GET AVAILABLE FOODS (quantity > 0)
    public List<Food> getAvailableFoods() {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM food_items WHERE quantity > 0 ORDER BY name ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Food food = new Food();
                food.setId(rs.getInt("id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setQuantity(rs.getInt("quantity"));
                food.setPrepTime(rs.getInt("prep_time"));
                foodList.add(food);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return foodList;
    }

    // GET LOW STOCK FOODS (quantity <= 5)
    public List<Food> getLowStockFoods() {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM food_items WHERE quantity <= 5 ORDER BY quantity ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Food food = new Food();
                food.setId(rs.getInt("id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setQuantity(rs.getInt("quantity"));
                food.setPrepTime(rs.getInt("prep_time"));
                foodList.add(food);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return foodList;
    }

    // UPDATE QUANTITY
    public boolean updateQuantity(int id, int quantity) {
        boolean status = false;
        String sql = "UPDATE food_items SET quantity=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, quantity);
            ps.setInt(2, id);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}