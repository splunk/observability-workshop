package com.shopeasy.web;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestClient;
import org.springframework.web.server.ResponseStatusException;

@Controller
public class StoreController {

    static final String CUSTOMER_KEY = "customer";
    private static final ParameterizedTypeReference<List<Product>> PRODUCT_LIST = new ParameterizedTypeReference<>() { };
    private static final ParameterizedTypeReference<List<String>> STRING_LIST = new ParameterizedTypeReference<>() { };
    private static final ParameterizedTypeReference<Map<String, Object>> JSON_MAP = new ParameterizedTypeReference<>() { };

    private final RestClient catalogClient;
    private final RestClient orderClient;
    private final CustomerDirectory customers;

    public StoreController(RestClient catalogClient, RestClient orderClient, CustomerDirectory customers) {
        this.catalogClient = catalogClient;
        this.orderClient = orderClient;
        this.customers = customers;
    }

    static Cart cartOf(HttpSession session) {
        Cart cart = (Cart) session.getAttribute(Cart.SESSION_KEY);
        if (cart == null) {
            cart = new Cart();
            session.setAttribute(Cart.SESSION_KEY, cart);
        }
        return cart;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("featured", catalogClient.get().uri("/api/products/featured").retrieve().body(PRODUCT_LIST));
        model.addAttribute("categories", catalogClient.get().uri("/api/categories").retrieve().body(STRING_LIST));
        return "home";
    }

    @GetMapping("/login")
    public String login(@RequestParam String customer, HttpSession session) {
        Customer c = customers.find(customer)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Unknown customer"));
        session.setAttribute(CUSTOMER_KEY, c);
        return "redirect:/";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    @GetMapping("/category")
    public String category(@RequestParam String name, Model model) {
        model.addAttribute("title", name);
        model.addAttribute("products", catalogClient.get().uri(b -> b.path("/api/products").queryParam("category", name).build())
                .retrieve().body(PRODUCT_LIST));
        return "list";
    }

    @GetMapping("/search")
    public String search(@RequestParam(defaultValue = "") String q, Model model) {
        List<Product> results = q.isBlank() ? List.of()
                : catalogClient.get().uri(b -> b.path("/api/search").queryParam("q", q).build()).retrieve().body(PRODUCT_LIST);
        model.addAttribute("title", "Results for \"" + q + "\"");
        model.addAttribute("query", q);
        model.addAttribute("products", results);
        return "list";
    }

    @GetMapping("/product")
    public String product(@RequestParam Long id, Model model) {
        try {
            model.addAttribute("product", catalogClient.get().uri(b -> b.path("/api/product").queryParam("id", id).build())
                    .retrieve().body(Product.class));
        } catch (HttpClientErrorException.NotFound e) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Product not found");
        }
        return "product";
    }

    @GetMapping("/cart")
    public String cart() {
        return "cart";
    }

    @PostMapping("/cart/remove")
    public String removeFromCart(@RequestParam Long productId, HttpSession session) {
        cartOf(session).remove(productId);
        return "redirect:/cart";
    }

    @GetMapping("/checkout")
    public String checkout(HttpSession session) {
        if (cartOf(session).isEmpty()) {
            return "redirect:/cart";
        }
        return "checkout";
    }

    @PostMapping("/checkout")
    public String placeOrder(@RequestParam String name, @RequestParam String email, @RequestParam String address,
                             @RequestParam String cardNumber, HttpSession session, Model model,
                             HttpServletResponse response) {
        Cart cart = cartOf(session);
        if (cart.isEmpty()) {
            return "redirect:/cart";
        }
        Customer customer = (Customer) session.getAttribute(CUSTOMER_KEY);
        List<Map<String, Object>> items = new ArrayList<>();
        for (Cart.Line line : cart.getLines()) {
            items.add(Map.of("productId", line.productId(), "sku", line.sku(), "name", line.name(),
                    "qty", line.qty(), "price", line.price()));
        }
        Map<String, Object> request = Map.of(
                "customerId", customer != null ? customer.id() : "guest",
                "email", email,
                "address", address,
                "cardNumber", cardNumber,
                "items", items);
        try {
            Map<String, Object> order = orderClient.post().uri("/api/orders").body(request).retrieve().body(JSON_MAP);
            cart.clear();
            return "redirect:/order/confirmation?ref=" + order.get("orderRef");
        } catch (HttpClientErrorException e) {
            Map<String, Object> body = e.getResponseBodyAs(JSON_MAP);
            model.addAttribute("checkoutError", body != null ? body.get("message") : "We could not place your order.");
            model.addAttribute("form", Map.of("name", name, "email", email, "address", address));
            response.setStatus(e.getStatusCode().value());
            return "checkout";
        }
    }

    @GetMapping("/order/confirmation")
    public String confirmation(@RequestParam String ref, Model model) {
        model.addAttribute("order", orderClient.get().uri(b -> b.path("/api/orders").queryParam("ref", ref).build())
                .retrieve().body(JSON_MAP));
        return "confirmation";
    }
}
