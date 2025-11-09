package com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB;

import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RootAWBResponse {

    private int awb_assign_status;
    private AWBResponse response;

    private GenericResponseDTO genericResponseDTO;

}
