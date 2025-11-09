package com.infinitio.wholesale.dto;

import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PagedResponse<T> {
    private List<T> data;
    private Metadata metadata;
    private GenericResponseDTO statusDto;
}
