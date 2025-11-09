package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.AddressDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AddressResponseDto {

    private AddressDto addressDto;
    private List<AddressDto> addressDtoList;
    private GenericResponseDTO genericResponseDTO;
}
