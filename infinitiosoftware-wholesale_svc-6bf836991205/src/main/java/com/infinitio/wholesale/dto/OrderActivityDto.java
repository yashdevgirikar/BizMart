package com.infinitio.wholesale.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class OrderActivityDto {

    private String orderActivityUUID;
    private String activity;
    private String date;
    private String location;
    private String srStatus;
    private String srStatusLabel;
    private String status;
    private String orderId;
}
