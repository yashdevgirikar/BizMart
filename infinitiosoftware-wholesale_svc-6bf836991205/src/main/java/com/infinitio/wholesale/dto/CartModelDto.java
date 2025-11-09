package com.infinitio.wholesale.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CartModelDto {
    private String cartModelId;
    private String productModelId;
    private String productModelName;
    private int quantity;
}