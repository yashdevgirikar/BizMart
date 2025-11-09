package com.infinitio.wholesale.dto.ShiprocketDtos.responses.ShipmentResponseDto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class ShipmentResponse {

    private Date pickup_scheduled_date;
    private String pickup_token_number;
    private int status;
    private String others;
    private PickupGeneratedDate pickup_generated_date;
    private String data;


}
