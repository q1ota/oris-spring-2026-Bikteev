package com.example.controlworkrewrite.api.dto;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
public class PriceUpdateRequest {
    private BigDecimal price;
}
