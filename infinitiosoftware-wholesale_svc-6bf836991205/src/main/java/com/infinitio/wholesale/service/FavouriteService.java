package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.request.FavouriteRequestDto;
import com.infinitio.wholesale.dto.response.FavouriteResponseDto;

public interface FavouriteService {
    FavouriteResponseDto addFavourite(FavouriteRequestDto requestDto);

    FavouriteResponseDto removeFavourite(String favouriteId);

    FavouriteResponseDto getFavouritesByUser(String userId);
}
