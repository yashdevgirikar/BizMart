package com.infinitio.wholesale.dto.ShiprocketDtos.requests;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class AssignAWBRequestDto {

    private String shipment_id;
    private String courier_id;

//    "shipment_id":"16090281",
//            "courier_id":"10"
}
