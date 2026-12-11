package com.shopeasy.web;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class Cart implements Serializable {

    public static final String SESSION_KEY = "cart";

    private final Map<Long, Line> lines = new LinkedHashMap<>();

    public void add(Product product, int qty) {
        lines.merge(product.id(), new Line(product.id(), product.sku(), product.name(), product.price(), qty),
                (a, b) -> new Line(a.productId(), a.sku(), a.name(), a.price(), a.qty() + b.qty()));
    }

    public void remove(Long productId) {
        lines.remove(productId);
    }

    public void clear() {
        lines.clear();
    }

    public List<Line> getLines() {
        return new ArrayList<>(lines.values());
    }

    public int getCount() {
        return lines.values().stream().mapToInt(Line::qty).sum();
    }

    public BigDecimal getTotal() {
        return lines.values().stream().map(Line::subtotal).reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public boolean isEmpty() {
        return lines.isEmpty();
    }

    public record Line(Long productId, String sku, String name, BigDecimal price, int qty) implements Serializable {
        public BigDecimal subtotal() {
            return price.multiply(BigDecimal.valueOf(qty));
        }
    }
}
