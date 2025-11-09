package com.infinitio.wholesale.model;

import lombok.Builder;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@Builder
public class ApiToken {

    private Long id;

    private String apiKey;

    private LocalDateTime createdAt;

    private LocalDateTime expirationDate;

    // Default constructor
    public ApiToken() {
    }

    // Constructor for creating an ApiToken without the ID
    public ApiToken(String apiKey, LocalDateTime createdAt, LocalDateTime expirationDate) {
        this.apiKey = apiKey;
        this.createdAt = createdAt;
        this.expirationDate = expirationDate;
    }

    // Constructor for creating an ApiToken with all fields including the ID
    public ApiToken(Long id, String apiKey, LocalDateTime createdAt, LocalDateTime expirationDate) {
        this.id = id;
        this.apiKey = apiKey;
        this.createdAt = createdAt;
        this.expirationDate = expirationDate;
    }
}