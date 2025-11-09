package com.infinitio.wholesale.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CartDto {
    private String cartId;
    private String userId;
    private ProductDto productDto;
    private List<CartModelDto> models;
    private int totalQuantity;
}
