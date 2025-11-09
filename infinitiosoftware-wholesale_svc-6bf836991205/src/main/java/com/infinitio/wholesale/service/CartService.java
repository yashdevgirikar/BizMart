package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.request.CartRequestDto;
import com.infinitio.wholesale.dto.response.CartResponseDto;

import java.util.List;

public interface CartService {

    CartResponseDto addToCart(CartRequestDto cartRequestDto);

    CartResponseDto getCartByUser(String userId);

    CartResponseDto removeCartItem(String cartId);

    CartResponseDto clearCart(List<String> cartIds);
}
