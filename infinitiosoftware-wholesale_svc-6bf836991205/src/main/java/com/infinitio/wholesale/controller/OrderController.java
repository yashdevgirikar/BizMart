package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.request.OrderRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.OrderResponseDto;
import com.infinitio.wholesale.service.OrderService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/order")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @PostMapping("/createOrder")
    public ResponseEntity<OrderResponseDto> createOrder(@RequestBody OrderRequestDto requestDto) {
        try {
            return ResponseEntity.ok(orderService.createOrder(requestDto));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    OrderResponseDto.builder()
                            .genericResponseDTO(new GenericResponseDTO(e.getMessage(), false))
                            .build()
            );
        }
    }

    @PostMapping("/changeOrderStatus")
    public ResponseEntity<OrderResponseDto> changeOrderStatus(@RequestBody OrderRequestDto requestDto) {
        try {
            return ResponseEntity.ok(orderService.changeOrderStatus(requestDto.getOrderId(),requestDto.getOrderStatus()));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    OrderResponseDto.builder()
                            .genericResponseDTO(new GenericResponseDTO(e.getMessage(), false))
                            .build()
            );
        }
    }

    @PostMapping("/getOrdersByUser")
    public ResponseEntity<OrderResponseDto> getOrdersByUser(@RequestParam String userId, @RequestParam String orderStatus, @RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        try {
            return ResponseEntity.ok(orderService.getOrdersByUser(userId,orderStatus, page, size));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    OrderResponseDto.builder()
                            .genericResponseDTO(new GenericResponseDTO(e.getMessage(), false))
                            .build()
            );
        }
    }

    @PostMapping("/get-order-by-id")
    public ResponseEntity<OrderResponseDto> getOrderById(@RequestParam String orderId) {
        try {
            return ResponseEntity.ok(orderService.getSpecificOrderById(orderId));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    OrderResponseDto.builder()
                            .genericResponseDTO(new GenericResponseDTO(e.getMessage(), false))
                            .build()
            );
        }
    }

    @PostMapping("/getOrdersBySeller")
    public ResponseEntity<OrderResponseDto> getOrdersBySeller(OrderRequestDto orderRequestDto) {
        try {
            return ResponseEntity.ok(orderService.getAllOrdersForShowingSeller(orderRequestDto));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    OrderResponseDto.builder()
                            .genericResponseDTO(new GenericResponseDTO(e.getMessage(), false))
                            .build()
            );
        }
    }

    @PostMapping("/delete-order-item-by-id")
    public ResponseEntity<GenericResponseDTO> deleteOrderItemById(@RequestParam String orderItemId) {
        try {
            return ResponseEntity.ok(orderService.deleteOrderItemById(orderItemId));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(
                    GenericResponseDTO.builder()
                            .message(e.getLocalizedMessage())
                            .success(Boolean.FALSE)
                            .build()

            );
        }
    }


}
