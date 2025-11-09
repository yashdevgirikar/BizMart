package com.infinitio.wholesale.dto.ShiprocketDtos.responses.ShipmentResponseDto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class ShipmentResponseBody {

    private int pickup_status;
    private ShipmentResponse response;
}
