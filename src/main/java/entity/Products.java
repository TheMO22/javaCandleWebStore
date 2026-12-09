package entity;

public class Products {
    private int ID;
    private String name;
    private String description;
    private String color;
    private double size;
    private double price;
    private String image;

    public Products(int ID, String name, String description, String color,
                    double size, double price) {
        this(ID, name, description, color, size, price, null);
    }

    public Products(int ID, String name, String description, String color,
                    double size, double price, String image) {
        this.ID = ID;
        this.name = name;
        this.description = description;
        this.color = color;
        this.size = size;
        this.price = price;
        this.image = image;
    }

    public Products(int ID, String name, String color, double size, double price) {
        this(ID, name, "", color, size, price, null);
    }

    public int getID() { return ID; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getColor() { return color; }
    public double getSize() { return size; }
    public double getPrice() { return price; }
    public String getImage() { return image; }

    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setImage(String image) { this.image = image; }

    @Override
    public String toString() {
        return "Products{" +
                "ID=" + ID +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", color='" + color + '\'' +
                ", size=" + size +
                ", price=" + price +
                ", image='" + image + '\'' +
                '}';
    }
}