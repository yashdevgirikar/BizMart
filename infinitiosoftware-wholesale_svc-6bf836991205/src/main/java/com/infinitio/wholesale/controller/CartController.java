package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.request.CartRequestDto;
import com.infinitio.wholesale.dto.response.CartResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.service.CartService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/cart")
@RequiredArgsConstructor
public class CartController {

    private final CartService cartService;

    @PostMapping("/addToCart")
    public ResponseEntity<CartResponseDto> addToCart(@RequestBody CartRequestDto cartRequestDto) {
        try {
            CartResponseDto response = cartService.addToCart(cartRequestDto);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    CartResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .message(e.getMessage())
                                    .success(Boolean.FALSE)
                                    .build())
                            .build()
            );
        }
    }

    @GetMapping("/getCartByUser")
    public ResponseEntity<CartResponseDto> getCartByUser(@RequestParam String userId) {
        try {
            CartResponseDto response = cartService.getCartByUser(userId);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    CartResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .message(e.getMessage())
                                    .success(Boolean.FALSE)
                                    .build())
                            .build()
            );
        }
    }

    @DeleteMapping("/remove")
    public ResponseEntity<CartResponseDto> removeCartItem(
            @RequestParam String cartId) {
        try {
            CartResponseDto response = cartService.removeCartItem(cartId);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    CartResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .message(e.getMessage())
                                    .success(Boolean.FALSE)
                                    .build())
                            .build()
            );
        }
    }

    @DeleteMapping("/clear")
    public ResponseEntity<CartResponseDto> clearCart(@RequestParam List<String> cartIds) {
        try {
            CartResponseDto response = cartService.clearCart(cartIds);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    CartResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .message(e.getMessage())
                                    .success(Boolean.FALSE)
                                    .build())
                            .build()
            );
        }
    }
}
