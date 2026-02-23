package model;

import java.sql.Timestamp;

public class Order {
    
    private int id;
    private String orderNumber;
    private int foodId;
    private String foodName;
    private int quantity;
    private double totalPrice;
    private int prepTime;
    private String status;
    private Timestamp orderTime;
    private Timestamp preparedTime;
    private String customerName;
    private String customerPhone;

    // Default Constructor
    public Order() {
    }

    // Parameterized Constructor
    public Order(int id, String orderNumber, int foodId, String foodName, 
                 int quantity, double totalPrice, int prepTime, String status) {
        this.id = id;
        this.orderNumber = orderNumber;
        this.foodId = foodId;
        this.foodName = foodName;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
        this.prepTime = prepTime;
        this.status = status;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getOrderNumber() {
        return orderNumber;
    }

    public void setOrderNumber(String orderNumber) {
        this.orderNumber = orderNumber;
    }

    public int getFoodId() {
        return foodId;
    }

    public void setFoodId(int foodId) {
        this.foodId = foodId;
    }

    public String getFoodName() {
        return foodName;
    }

    public void setFoodName(String foodName) {
        this.foodName = foodName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public int getPrepTime() {
        return prepTime;
    }

    public void setPrepTime(int prepTime) {
        this.prepTime = prepTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getOrderTime() {
        return orderTime;
    }

    public void setOrderTime(Timestamp orderTime) {
        this.orderTime = orderTime;
    }

    public Timestamp getPreparedTime() {
        return preparedTime;
    }

    public void setPreparedTime(Timestamp preparedTime) {
        this.preparedTime = preparedTime;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerPhone() {
        return customerPhone;
    }

    public void setCustomerPhone(String customerPhone) {
        this.customerPhone = customerPhone;
    }

    @Override
    public String toString() {
        return "Order [id=" + id + ", orderNumber=" + orderNumber + 
               ", foodName=" + foodName + ", status=" + status + "]";
    }
}