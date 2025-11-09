package com.infinitio.wholesale.controller;




import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.OrderActivityResponseDto;
import com.infinitio.wholesale.service.ShipRocketService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.concurrent.ExecutionException;

@RestController
public class ShipRocketController {

    private final ShipRocketService shipRocketService;

    private final Logger log = LoggerFactory.getLogger(ShipRocketController.class);

    public ShipRocketController(ShipRocketService shipRocketService) {
        this.shipRocketService = shipRocketService;
    }



    @PostMapping("/web-hook")
    public void handleWebhook(@RequestBody Map<String, Object> payload) throws ExecutionException, InterruptedException {
        try {
            shipRocketService.saveDataOfWebhook(payload);
        } catch (Exception e) {
            log.error("Exception occur in handleShipWebhook Controller {} : ", e.getMessage());
        }
    }

    @GetMapping("/getOrderActivity")
    public ResponseEntity<?> getOrderActivity(@RequestParam String orderId) {
        try {
            OrderActivityResponseDto orderActivityResponseDto = this.shipRocketService.getOrderActivity(orderId);
            return new ResponseEntity<>(OrderActivityResponseDto.builder()
                    .orderActivityDtoList(orderActivityResponseDto.getOrderActivityDtoList())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build(), HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(OrderActivityResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(e.getMessage())
                            .success(Boolean.FALSE)
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    @GetMapping("/getLatestActivityByOrder")
    public ResponseEntity<?> getLatestActivityByOrder(@RequestParam String orderId) {
        try {
            OrderActivityResponseDto orderActivityResponseDto = this.shipRocketService.getLatestActivityByOrder(orderId);
            return new ResponseEntity<>(OrderActivityResponseDto.builder()
                    .orderActivityDto(orderActivityResponseDto.getOrderActivityDto())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build(), HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(OrderActivityResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(e.getMessage())
                            .success(Boolean.FALSE)
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
}
