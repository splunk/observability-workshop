package com.shopeasy.web;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.web.client.RestClient;

@SpringBootApplication
public class WebStoreApplication {
    public static void main(String[] args) {
        SpringApplication.run(WebStoreApplication.class, args);
    }

    @Bean
    RestClient catalogClient(@Value("${shopeasy.catalog-url}") String url) {
        return RestClient.create(url);
    }

    @Bean
    RestClient orderClient(@Value("${shopeasy.order-url}") String url) {
        return RestClient.create(url);
    }
}
