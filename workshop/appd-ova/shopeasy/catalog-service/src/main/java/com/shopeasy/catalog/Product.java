package com.shopeasy.catalog;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import java.math.BigDecimal;

@Entity
public class Product {
    @Id
    private Long id;
    private String sku;
    private String name;
    private String category;
    @Column(length = 1000)
    private String description;
    private BigDecimal price;
    private int stock;
    private boolean featured;

    protected Product() {
    }

    public Product(Long id, String sku, String name, String category, String description,
                   BigDecimal price, int stock, boolean featured) {
        this.id = id;
        this.sku = sku;
        this.name = name;
        this.category = category;
        this.description = description;
        this.price = price;
        this.stock = stock;
        this.featured = featured;
    }

    public Long getId() { return id; }
    public String getSku() { return sku; }
    public String getName() { return name; }
    public String getCategory() { return category; }
    public String getDescription() { return description; }
    public BigDecimal getPrice() { return price; }
    public int getStock() { return stock; }
    public boolean isFeatured() { return featured; }

    public void setStock(int stock) { this.stock = stock; }
}
