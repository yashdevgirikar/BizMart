package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.CartDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CartResponseDto {
    private CartDto cartDto;
    private List<CartDto> cartDtoList;
    private GenericResponseDTO genericResponseDTO;
}
