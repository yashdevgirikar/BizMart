package com.infinitio.wholesale.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class FavouriteDto {
    private String favouriteId;
    private String userId;
    private ProductDto productDto;
}

