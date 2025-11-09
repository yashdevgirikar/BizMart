package com.infinitio.wholesale.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OrderRequestDto {
    private String orderId;
    private String orderStatus;
    private String userId;
    private List<String> cartIdList;
    private String addressId;


    // added in case sellerId or UserId
    private String sellerId;

    private Integer pageNo = 0;         // Default page number
    private Integer pageSize = 10;

}
