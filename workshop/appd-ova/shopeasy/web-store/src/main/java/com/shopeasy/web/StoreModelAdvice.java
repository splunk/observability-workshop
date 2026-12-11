package com.shopeasy.web;

import jakarta.servlet.http.HttpSession;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

/** Adds the browser agent (EUM) settings, the signed-in customer and the cart to every page. */
@ControllerAdvice
public class StoreModelAdvice {

    private final Map<String, Object> eum = new LinkedHashMap<>();

    public StoreModelAdvice(@Value("${shopeasy.eum.app-key:}") String appKey,
                            @Value("${shopeasy.eum.beacon-url:}") String beaconUrl,
                            @Value("${shopeasy.eum.cdn-url:https://cdn.appdynamics.com}") String cdnUrl) {
        eum.put("enabled", !appKey.isBlank() && !beaconUrl.isBlank());
        eum.put("appKey", appKey);
        eum.put("beaconUrl", beaconUrl);
        eum.put("extUrl", cdnUrl);
        eum.put("scriptUrl", cdnUrl + "/adrum/adrum-latest.js");
    }

    @ModelAttribute("eum")
    public Map<String, Object> eum() {
        return eum;
    }

    @ModelAttribute("customer")
    public Customer customer(HttpSession session) {
        return (Customer) session.getAttribute(StoreController.CUSTOMER_KEY);
    }

    @ModelAttribute("cart")
    public Cart cart(HttpSession session) {
        return StoreController.cartOf(session);
    }

    /** User data attached to every browser page view and Ajax request. */
    @ModelAttribute("eumUser")
    public Map<String, Object> eumUser(HttpSession session) {
        Customer c = customer(session);
        Cart cart = cart(session);
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("customerId", c != null ? c.id() : "guest");
        data.put("customerName", c != null ? c.name() : "Guest");
        data.put("loyaltyTier", c != null ? c.tier() : "None");
        data.put("city", c != null ? c.city() : "Unknown");
        Map<String, Object> doubles = new LinkedHashMap<>();
        doubles.put("cartValue", cart.getTotal().doubleValue());
        Map<String, Object> user = new LinkedHashMap<>();
        user.put("data", data);
        user.put("doubles", doubles);
        return user;
    }
}
