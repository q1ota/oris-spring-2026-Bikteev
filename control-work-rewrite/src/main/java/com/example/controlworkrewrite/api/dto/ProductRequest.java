package com.example.controlworkrewrite.api.dto;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
public class ProductRequest {
    private String name;
    private String description;
    private BigDecimal price;
    private String brand;
    private String imageUrl;
    private boolean available = true;
    private Long categoryId;
}
