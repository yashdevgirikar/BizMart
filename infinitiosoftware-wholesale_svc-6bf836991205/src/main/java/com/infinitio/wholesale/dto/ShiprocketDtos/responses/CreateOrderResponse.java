package com.infinitio.wholesale.dto.ShiprocketDtos.responses;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class CreateOrderResponse {

    private String order_id;
    private int shipment_id;
    private String status;
    private int status_code;
    private int onboarding_completed_now;
    private String awb_code;
    private String courier_company_id;
    private String courier_name;

}
