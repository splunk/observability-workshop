package com.shopeasy.web;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.client.RestClient;

/** Ajax endpoints called from the browser, so EUM Ajax requests correlate with backend transactions. */
@RestController
@RequestMapping("/api")
public class CartApiController {

    private static final ParameterizedTypeReference<List<Product>> PRODUCT_LIST = new ParameterizedTypeReference<>() { };

    private final RestClient catalogClient;

    public CartApiController(RestClient catalogClient) {
        this.catalogClient = catalogClient;
    }

    @PostMapping("/cart/add")
    public ResponseEntity<Map<String, Object>> add(@RequestBody Map<String, Object> request, HttpSession session) {
        long productId = ((Number) request.get("productId")).longValue();
        int qty = request.get("qty") instanceof Number n ? n.intValue() : 1;
        if (qty < 1 || qty > 5) {
            return ResponseEntity.badRequest().body(Map.of("message", "Quantity must be between 1 and 5"));
        }
        Product product = catalogClient.get().uri(b -> b.path("/api/product").queryParam("id", productId).build())
                .retrieve().body(Product.class);
        Cart cart = StoreController.cartOf(session);
        cart.add(product, qty);
        return ResponseEntity.ok(Map.of("count", cart.getCount(), "total", cart.getTotal()));
    }

    @GetMapping("/cart/summary")
    public Map<String, Object> summary(HttpSession session) {
        Cart cart = StoreController.cartOf(session);
        return Map.of("count", cart.getCount(), "total", cart.getTotal());
    }

    @GetMapping("/recommendations")
    public List<Product> recommendations(@RequestParam String category, @RequestParam Long exclude) {
        return catalogClient.get().uri(b -> b.path("/api/products").queryParam("category", category).build())
                .retrieve().body(PRODUCT_LIST).stream()
                .filter(p -> !p.id().equals(exclude))
                .limit(3)
                .toList();
    }
}
