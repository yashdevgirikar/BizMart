package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.FavouriteDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class FavouriteResponseDto {
    private FavouriteDto favouriteDto;
    private List<FavouriteDto> favouriteDtoList;
    private GenericResponseDTO genericResponseDTO;
}
