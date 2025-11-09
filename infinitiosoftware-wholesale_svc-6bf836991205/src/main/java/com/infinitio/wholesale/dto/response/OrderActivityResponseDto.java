package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.OrderActivityDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class OrderActivityResponseDto {

    private OrderActivityDto orderActivityDto;
    private List<OrderActivityDto> orderActivityDtoList;
    private GenericResponseDTO genericResponseDTO;
}
