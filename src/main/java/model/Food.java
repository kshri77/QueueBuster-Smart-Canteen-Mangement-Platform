package model;

public class Food {
    
    private int id;
    private String name;
    private double price;
    private int quantity;
    private int prepTime;

    // Default Constructor
    public Food() {
    }

    // Parameterized Constructor
    public Food(int id, String name, double price, int quantity, int prepTime) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.prepTime = prepTime;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public int getPrepTime() {
        return prepTime;
    }

    public void setPrepTime(int prepTime) {
        this.prepTime = prepTime;
    }

    @Override
    public String toString() {
        return "Food [id=" + id + ", name=" + name + ", price=" + price + 
               ", quantity=" + quantity + ", prepTime=" + prepTime + "]";
    }
}