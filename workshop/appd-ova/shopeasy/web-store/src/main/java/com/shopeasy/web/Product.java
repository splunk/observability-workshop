package com.shopeasy.web;

import java.io.Serializable;
import java.math.BigDecimal;

public record Product(Long id, String sku, String name, String category, String description,
                      BigDecimal price, int stock, boolean featured) implements Serializable {
}
