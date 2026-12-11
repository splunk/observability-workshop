package com.shopeasy.payment;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/payments")
public class PaymentController {

    private static final Logger log = LoggerFactory.getLogger(PaymentController.class);
    private static final String DECLINED_TEST_CARD = "4000000000000002";
    private static final BigDecimal FRAUD_REVIEW_THRESHOLD = new BigDecimal("1500");

    @PostMapping("/authorize")
    public ResponseEntity<Map<String, Object>> authorize(@RequestBody Map<String, Object> request) {
        String orderRef = String.valueOf(request.get("orderRef"));
        String card = String.valueOf(request.get("cardNumber")).replaceAll("\\s", "");
        BigDecimal amount = new BigDecimal(String.valueOf(request.get("amount")));

        sleep(ThreadLocalRandom.current().nextLong(80, 250));

        if (amount.compareTo(FRAUD_REVIEW_THRESHOLD) > 0) {
            runFraudScreening(amount);
        }
        if (ThreadLocalRandom.current().nextInt(100) < 2) {
            throw new PaymentGatewayException("Upstream card network timeout for order " + orderRef);
        }

        Map<String, Object> body = new LinkedHashMap<>();
        body.put("orderRef", orderRef);
        if (DECLINED_TEST_CARD.equals(card)) {
            log.warn("Card declined for order {}", orderRef);
            body.put("status", "DECLINED");
            body.put("reason", "Insufficient funds");
            return ResponseEntity.status(HttpStatus.PAYMENT_REQUIRED).body(body);
        }
        body.put("status", "APPROVED");
        body.put("authCode", UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        return ResponseEntity.ok(body);
    }

    private void runFraudScreening(BigDecimal amount) {
        sleep(ThreadLocalRandom.current().nextLong(1500, 3000));
        log.info("Fraud screening completed for amount {}", amount);
    }

    @ExceptionHandler(PaymentGatewayException.class)
    public ResponseEntity<Map<String, Object>> gatewayError(PaymentGatewayException e) {
        log.error("Payment gateway failure", e);
        return ResponseEntity.status(HttpStatus.BAD_GATEWAY)
                .body(Map.of("status", "ERROR", "reason", e.getMessage()));
    }

    private static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    static class PaymentGatewayException extends RuntimeException {
        PaymentGatewayException(String message) {
            super(message);
        }
    }
}
