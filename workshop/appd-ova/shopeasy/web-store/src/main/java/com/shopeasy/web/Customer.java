package com.shopeasy.web;

import java.io.Serializable;

public record Customer(String id, String name, String email, String tier, String city, String address)
        implements Serializable {
}
