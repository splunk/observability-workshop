package com.shopeasy.web;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Optional;
import org.springframework.stereotype.Component;

/** Fixed demo customers; the load driver logs in as these IDs (C1001-C1040). */
@Component
public class CustomerDirectory {

    private static final String[] FIRST = {"Ana", "Ben", "Carla", "David", "Elena", "Frank", "Grace", "Hiro",
            "Isabel", "Jamal", "Kim", "Luis", "Maya", "Noah", "Olivia", "Priya", "Quinn", "Rosa", "Sam", "Tara"};
    private static final String[] LAST = {"Silva", "Turner", "Nguyen", "Okafor"};
    private static final String[] CITIES = {"New York", "Chicago", "Austin", "Seattle", "Miami", "Denver",
            "Boston", "San Jose"};
    private static final String[] TIERS = {"Gold", "Silver", "Bronze", "Silver", "Bronze"};

    private final Map<String, Customer> customers = new LinkedHashMap<>();

    public CustomerDirectory() {
        for (int i = 0; i < 40; i++) {
            String id = "C" + (1001 + i);
            String first = FIRST[i % FIRST.length];
            String last = LAST[i / FIRST.length % LAST.length];
            String city = CITIES[i % CITIES.length];
            customers.put(id, new Customer(id, first + " " + last,
                    (first + "." + last + "@example.com").toLowerCase(),
                    TIERS[i % TIERS.length], city, (100 + i) + " Main Street, " + city));
        }
    }

    public Optional<Customer> find(String id) {
        return Optional.ofNullable(customers.get(id));
    }
}
