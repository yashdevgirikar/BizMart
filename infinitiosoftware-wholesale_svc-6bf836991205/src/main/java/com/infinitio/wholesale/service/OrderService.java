package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.request.OrderRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.OrderResponseDto;

public interface OrderService {
    OrderResponseDto createOrder(OrderRequestDto requestDto);

    OrderResponseDto changeOrderStatus(String orderId, String status);

    OrderResponseDto getOrdersByUser(String userId,String status, int page, int size);

    OrderResponseDto getSpecificOrderById(String orderId);

    OrderResponseDto getAllOrdersForShowingSeller(OrderRequestDto orderRequestDto);

    GenericResponseDTO deleteOrderItemById(String orderItemId);

}
