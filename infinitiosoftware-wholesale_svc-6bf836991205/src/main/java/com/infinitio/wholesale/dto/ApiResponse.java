package com.infinitio.wholesale.dto;

import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import lombok.*;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ApiResponse<T> {
    private T item;
    private List<T> list;
    private GenericResponseDTO status;
}