package com.infinitio.wholesale.dto;

import jakarta.persistence.Column;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class OrderDto {
    private String orderId;
    private String userId;
    private int totalQuantity;
    private Double totalAmount;

//    newly added fields


    private String orderStatus;


    private String paymentMethod;


    private Double deliveryCharges;


    private Double subAmount;

    private AddressDto addressDto;


    private List<OrderItemDto> items;
}