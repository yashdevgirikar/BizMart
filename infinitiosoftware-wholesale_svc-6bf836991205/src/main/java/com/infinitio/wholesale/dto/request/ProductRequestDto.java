package com.infinitio.wholesale.dto.request;

import jakarta.persistence.Column;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ProductRequestDto {

    private String productId;

    private String name;

    private BigDecimal sellingPrice;

    private BigDecimal mrp;

    private Integer moq;

    private Double rating;

    private String categoryId;


//    newly added fields

    private Double tax;
    private String productSku;
    private Integer stockQuantity;
    private Double weightInGrams;
    private String visibleStatus;
    private String description;

    private String userId;


}
