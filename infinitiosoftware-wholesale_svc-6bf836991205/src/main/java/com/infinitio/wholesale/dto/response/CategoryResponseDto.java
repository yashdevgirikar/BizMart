package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.CategoryDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CategoryResponseDto {

    private CategoryDto categoryDto;
    private List<CategoryDto> categoryDtoList;
    private GenericResponseDTO genericResponseDTO;

}
