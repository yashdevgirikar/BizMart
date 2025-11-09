package com.infinitio.wholesale.dto.ShiprocketDtos.responses.ShipmentResponseDto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Builder
public class PickupGeneratedDate {
    private Date date;
    private int timezone_type;
    private String timezone;
}
