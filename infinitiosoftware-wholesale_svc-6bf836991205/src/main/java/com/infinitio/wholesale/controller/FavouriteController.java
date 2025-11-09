package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.request.FavouriteRequestDto;
import com.infinitio.wholesale.dto.response.FavouriteResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.service.FavouriteService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/favourites")
public class FavouriteController {

    private final FavouriteService favouriteService;

    public FavouriteController(FavouriteService favouriteService) {
        this.favouriteService = favouriteService;
    }

    @PostMapping("/addFavourite")
    public ResponseEntity<FavouriteResponseDto> addFavourite(@RequestBody FavouriteRequestDto requestDto) {
        try {
            return ResponseEntity.ok(favouriteService.addFavourite(requestDto));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(FavouriteResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .success(Boolean.FALSE)
                                    .message(Constants.FAILED)
                                    .build())
                            .build());
        }
    }

    @DeleteMapping("/removeFavourite")
    public ResponseEntity<FavouriteResponseDto> removeFavourite(@RequestParam String favouriteId) {
        try {
            return ResponseEntity.ok(favouriteService.removeFavourite(favouriteId));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(FavouriteResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .success(Boolean.FALSE)
                                    .message(Constants.FAILED)
                                    .build())
                            .build());
        }
    }

    @GetMapping("/getFavouritesByUser")
    public ResponseEntity<FavouriteResponseDto> getFavouritesByUser(@RequestParam String userId) {
        try {
            return ResponseEntity.ok(favouriteService.getFavouritesByUser(userId));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(FavouriteResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .success(Boolean.FALSE)
                                    .message(Constants.FAILED)
                                    .build())
                            .build());
        }
    }
}
