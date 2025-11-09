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
public class OrderItemDto {
    private String productId;
    private String productName;
    private String productModelId;
    private String productModelName;
    private int quantity;
    private ProductDto productDto;
    private Double price;
    private String orderItemId;

    private List<CartModelDto> cartModelDtoList;

    // this one for single image
    private ImageDto imageDto;

}
