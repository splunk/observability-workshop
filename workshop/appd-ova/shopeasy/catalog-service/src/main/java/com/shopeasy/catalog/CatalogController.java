package com.shopeasy.catalog;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class CatalogController {

    private final ProductRepository products;

    public CatalogController(ProductRepository products) {
        this.products = products;
    }

    @GetMapping("/products/featured")
    public List<Product> featured() {
        return products.findByFeaturedTrueOrderByIdAsc();
    }

    @GetMapping("/categories")
    public List<String> categories() {
        return products.findCategories();
    }

    @GetMapping("/products")
    public List<Product> byCategory(@RequestParam String category) {
        return products.findByCategoryIgnoreCaseOrderByNameAsc(category);
    }

    @GetMapping("/product")
    public ResponseEntity<Product> product(@RequestParam Long id) {
        return products.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/search")
    public List<Product> search(@RequestParam String q) {
        Map<Long, Product> results = new LinkedHashMap<>();
        products.searchByNameOrCategory(q).forEach(p -> results.put(p.getId(), p));
        if (results.isEmpty() || q.length() >= 7) {
            fullTextSearch(q).forEach(p -> results.putIfAbsent(p.getId(), p));
        }
        return new ArrayList<>(results.values());
    }

    /** Description scan used for long or unmatched terms; deliberately slow so it shows up in snapshots. */
    private List<Product> fullTextSearch(String q) {
        long delay = q.toLowerCase().contains("vintage") ? 2500 : ThreadLocalRandom.current().nextLong(300, 900);
        sleep(delay);
        return products.searchDescriptions(q);
    }

    @PostMapping("/inventory/reserve")
    @Transactional
    public ResponseEntity<Map<String, Object>> reserve(@RequestBody List<Map<String, Object>> items) {
        Map<String, Object> result = new LinkedHashMap<>();
        for (Map<String, Object> item : items) {
            Long productId = ((Number) item.get("productId")).longValue();
            int qty = ((Number) item.get("qty")).intValue();
            Product p = products.findById(productId).orElse(null);
            if (p == null || p.getStock() < qty) {
                result.put("reserved", false);
                result.put("productId", productId);
                result.put("message", "Insufficient stock");
                return ResponseEntity.status(HttpStatus.CONFLICT).body(result);
            }
            p.setStock(p.getStock() - qty);
        }
        result.put("reserved", true);
        return ResponseEntity.ok(result);
    }

    @Scheduled(fixedDelay = 60_000)
    @Transactional
    public void replenish() {
        for (Product p : products.findByStockLessThan(10)) {
            p.setStock(100);
        }
    }

    private static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}
