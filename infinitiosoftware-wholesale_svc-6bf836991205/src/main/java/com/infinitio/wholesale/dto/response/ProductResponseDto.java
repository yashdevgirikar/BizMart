package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.ProductDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ProductResponseDto {

    private ProductDto productDto;
    private List<ProductDto> productDtoList;
    private GenericResponseDTO genericResponseDTO;

    private int size;
    private int number;
    private long totalElements;
    private int totalPages;
}
