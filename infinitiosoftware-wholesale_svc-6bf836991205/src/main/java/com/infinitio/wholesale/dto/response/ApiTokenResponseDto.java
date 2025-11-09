package com.infinitio.wholesale.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class ApiTokenResponseDto {

    private String accessToken;
    private GenericResponseDTO genericResponseDTO;

}
