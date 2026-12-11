package com.shopeasy.order;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.client.HttpStatusCodeException;
import org.springframework.web.client.RestClient;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    private static final Logger log = LoggerFactory.getLogger(OrderController.class);

    private final OrderRepository orders;
    private final RestClient catalogClient;
    private final RestClient paymentClient;

    public OrderController(OrderRepository orders, RestClient catalogClient, RestClient paymentClient) {
        this.orders = orders;
        this.catalogClient = catalogClient;
        this.paymentClient = paymentClient;
    }

    @PostMapping
    @SuppressWarnings("unchecked")
    public ResponseEntity<Map<String, Object>> placeOrder(@RequestBody Map<String, Object> request) {
        List<Map<String, Object>> items = (List<Map<String, Object>>) request.get("items");
        String orderRef = "SE-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        CustomerOrder order = new CustomerOrder();
        order.setOrderRef(orderRef);
        order.setCustomerId(String.valueOf(request.get("customerId")));
        order.setCustomerEmail(String.valueOf(request.get("email")));
        order.setShippingAddress(String.valueOf(request.get("address")));

        BigDecimal total = BigDecimal.ZERO;
        List<Map<String, Object>> reservation = new ArrayList<>();
        for (Map<String, Object> item : items) {
            Long productId = ((Number) item.get("productId")).longValue();
            int qty = ((Number) item.get("qty")).intValue();
            BigDecimal price = new BigDecimal(String.valueOf(item.get("price")));
            order.getLines().add(new CustomerOrder.Line(productId, String.valueOf(item.get("sku")),
                    String.valueOf(item.get("name")), qty, price));
            total = total.add(price.multiply(BigDecimal.valueOf(qty)));
            reservation.add(Map.of("productId", productId, "qty", qty));
        }
        order.setTotal(total);

        try {
            catalogClient.post().uri("/api/inventory/reserve").body(reservation).retrieve().toBodilessEntity();
        } catch (HttpStatusCodeException e) {
            return reject(order, "OUT_OF_STOCK", HttpStatus.CONFLICT, "One of the items just sold out.");
        }

        Map<String, Object> payment = Map.of(
                "orderRef", orderRef,
                "amount", total,
                "cardNumber", String.valueOf(request.get("cardNumber")),
                "customerId", order.getCustomerId());
        try {
            Map<String, Object> auth = paymentClient.post().uri("/api/payments/authorize")
                    .body(payment).retrieve().body(Map.class);
            order.setStatus("CONFIRMED");
            order.setAuthCode(String.valueOf(auth.get("authCode")));
        } catch (HttpStatusCodeException e) {
            if (e.getStatusCode().value() == HttpStatus.PAYMENT_REQUIRED.value()) {
                return reject(order, "PAYMENT_DECLINED", HttpStatus.PAYMENT_REQUIRED,
                        "Your card was declined. Please use a different card.");
            }
            log.error("Payment service failed for order {}: {}", orderRef, e.getStatusCode());
            throw new IllegalStateException("Payment processing unavailable for order " + orderRef, e);
        }

        orders.save(order);
        log.info("Order {} confirmed for customer {} total {}", orderRef, order.getCustomerId(), total);
        return ResponseEntity.status(HttpStatus.CREATED).body(summary(order, null));
    }

    @GetMapping
    public ResponseEntity<Map<String, Object>> byRef(@RequestParam String ref) {
        return orders.findByOrderRef(ref)
                .map(o -> ResponseEntity.ok(summary(o, null)))
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/history")
    public List<CustomerOrder> history(@RequestParam String customerId) {
        return orders.findTop10ByCustomerIdOrderByCreatedAtDesc(customerId);
    }

    private ResponseEntity<Map<String, Object>> reject(CustomerOrder order, String status, HttpStatus http, String message) {
        order.setStatus(status);
        orders.save(order);
        log.warn("Order {} rejected: {}", order.getOrderRef(), status);
        return ResponseEntity.status(http).body(summary(order, message));
    }

    private static Map<String, Object> summary(CustomerOrder o, String message) {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("orderRef", o.getOrderRef());
        m.put("status", o.getStatus());
        m.put("total", o.getTotal());
        m.put("authCode", o.getAuthCode());
        m.put("lines", o.getLines());
        if (message != null) {
            m.put("message", message);
        }
        return m;
    }
}
