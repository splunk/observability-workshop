package com.shopeasy.catalog;

import java.math.BigDecimal;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class CatalogSeeder implements CommandLineRunner {

    private final ProductRepository products;

    public CatalogSeeder(ProductRepository products) {
        this.products = products;
    }

    @Override
    public void run(String... args) {
        if (products.count() > 0) {
            return;
        }
        products.saveAll(List.of(
            p(101, "EL-101", "Noise-Cancelling Headphones", "Electronics", "Wireless over-ear headphones with 30-hour battery.", "249.99", true),
            p(102, "EL-102", "4K Action Camera", "Electronics", "Waterproof action camera with image stabilization.", "329.00", true),
            p(103, "EL-103", "Smart Watch Pro", "Electronics", "Fitness tracking, GPS and contactless payments.", "399.00", false),
            p(104, "EL-104", "Bluetooth Speaker", "Electronics", "Portable speaker with deep bass and 12-hour battery.", "79.95", false),
            p(105, "EL-105", "Gaming Laptop 16\"", "Electronics", "High refresh display, RTX graphics, 32 GB RAM.", "2399.00", true),
            p(106, "EL-106", "Vintage Turntable", "Electronics", "Belt-drive turntable with a vintage walnut finish.", "189.00", false),
            p(201, "HM-201", "Espresso Machine", "Home", "15-bar pump espresso maker with milk frother.", "449.00", true),
            p(202, "HM-202", "Cast Iron Skillet", "Home", "Pre-seasoned 12-inch skillet.", "39.99", false),
            p(203, "HM-203", "Robot Vacuum", "Home", "Self-emptying robot vacuum with mapping.", "599.00", false),
            p(204, "HM-204", "Linen Duvet Set", "Home", "Stonewashed linen duvet cover and pillowcases.", "159.00", false),
            p(205, "HM-205", "Vintage Wall Clock", "Home", "Restored vintage station clock.", "129.00", false),
            p(301, "OD-301", "Two-Person Tent", "Outdoors", "Lightweight backpacking tent, 1.8 kg.", "279.00", true),
            p(302, "OD-302", "Trail Running Shoes", "Outdoors", "Grippy outsole and rock plate for technical trails.", "139.00", false),
            p(303, "OD-303", "Insulated Water Bottle", "Outdoors", "Keeps drinks cold for 24 hours.", "34.95", false),
            p(304, "OD-304", "Camping Stove", "Outdoors", "Compact canister stove with piezo ignition.", "59.00", false),
            p(305, "OD-305", "Hiking Backpack 45L", "Outdoors", "Ventilated back panel and rain cover.", "189.00", false),
            p(401, "BK-401", "The Observability Handbook", "Books", "Practical guide to metrics, traces and logs.", "44.99", true),
            p(402, "BK-402", "Distributed Systems Patterns", "Books", "Patterns for reliable distributed applications.", "52.00", false),
            p(403, "BK-403", "Cooking for Engineers", "Books", "Recipes explained with diagrams.", "29.99", false),
            p(404, "BK-404", "Vintage Travel Posters", "Books", "Coffee-table book of vintage travel art.", "64.00", false),
            p(501, "AP-501", "Merino Wool Sweater", "Apparel", "Soft, breathable crew-neck sweater.", "98.00", false),
            p(502, "AP-502", "Rain Jacket", "Apparel", "Packable waterproof shell.", "149.00", true),
            p(503, "AP-503", "Denim Jacket", "Apparel", "Classic vintage-wash denim jacket.", "89.00", false),
            p(504, "AP-504", "Running Shorts", "Apparel", "Lightweight shorts with zip pocket.", "45.00", false),
            p(505, "AP-505", "Leather Belt", "Apparel", "Full-grain leather belt.", "55.00", false)
        ));
    }

    private static Product p(long id, String sku, String name, String category, String description,
                             String price, boolean featured) {
        return new Product(id, sku, name, category, description, new BigDecimal(price), 100, featured);
    }
}
