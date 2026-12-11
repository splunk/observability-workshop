package com.shopeasy.order;

import jakarta.persistence.CollectionTable;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Embeddable;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
public class CustomerOrder {

    @Id
    @GeneratedValue
    private Long id;
    private String orderRef;
    private String customerId;
    private String customerEmail;
    private String shippingAddress;
    private BigDecimal total;
    private String status;
    private String authCode;
    private Instant createdAt = Instant.now();

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "order_line")
    private List<Line> lines = new ArrayList<>();

    public Long getId() { return id; }
    public String getOrderRef() { return orderRef; }
    public void setOrderRef(String orderRef) { this.orderRef = orderRef; }
    public String getCustomerId() { return customerId; }
    public void setCustomerId(String customerId) { this.customerId = customerId; }
    public String getCustomerEmail() { return customerEmail; }
    public void setCustomerEmail(String customerEmail) { this.customerEmail = customerEmail; }
    public String getShippingAddress() { return shippingAddress; }
    public void setShippingAddress(String shippingAddress) { this.shippingAddress = shippingAddress; }
    public BigDecimal getTotal() { return total; }
    public void setTotal(BigDecimal total) { this.total = total; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getAuthCode() { return authCode; }
    public void setAuthCode(String authCode) { this.authCode = authCode; }
    public Instant getCreatedAt() { return createdAt; }
    public List<Line> getLines() { return lines; }

    @Embeddable
    public static class Line {
        private Long productId;
        private String sku;
        private String name;
        private int qty;
        private BigDecimal unitPrice;

        protected Line() {
        }

        public Line(Long productId, String sku, String name, int qty, BigDecimal unitPrice) {
            this.productId = productId;
            this.sku = sku;
            this.name = name;
            this.qty = qty;
            this.unitPrice = unitPrice;
        }

        public Long getProductId() { return productId; }
        public String getSku() { return sku; }
        public String getName() { return name; }
        public int getQty() { return qty; }
        public BigDecimal getUnitPrice() { return unitPrice; }
    }
}
