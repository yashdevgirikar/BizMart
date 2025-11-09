package com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Builder
public class AWBResponse {

    private ActualAWBResponse data;

}
