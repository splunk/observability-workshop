package com.shopeasy.order;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.web.client.RestClient;

@SpringBootApplication
public class OrderApplication {
    public static void main(String[] args) {
        SpringApplication.run(OrderApplication.class, args);
    }

    @Bean
    RestClient catalogClient(@Value("${shopeasy.catalog-url}") String url) {
        return RestClient.create(url);
    }

    @Bean
    RestClient paymentClient(@Value("${shopeasy.payment-url}") String url) {
        return RestClient.create(url);
    }
}
