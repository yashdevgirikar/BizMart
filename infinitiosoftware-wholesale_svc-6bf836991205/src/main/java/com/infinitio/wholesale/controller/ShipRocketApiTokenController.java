package com.infinitio.wholesale.controller;


import com.infinitio.wholesale.dto.ShiprocketDtos.requests.AssignAWBRequestDto;
import com.infinitio.wholesale.dto.ShiprocketDtos.requests.CreateOrder;
import com.infinitio.wholesale.dto.response.ApiTokenResponseDto;
import com.infinitio.wholesale.model.ApiToken;
import com.infinitio.wholesale.service.ShipRocketService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;


@RestController
@RequestMapping("apiToken")
public class ShipRocketApiTokenController {

    private final ShipRocketService shipRocketService;
    private final Logger log = LoggerFactory.getLogger(ShipRocketApiTokenController.class);

    @Autowired
    public ShipRocketApiTokenController(ShipRocketService shipRocketService) {
        this.shipRocketService = shipRocketService;
    }

    @PostMapping("/generate")
    public ResponseEntity<?> generateToken() {
        try {
            ApiToken apiToken = shipRocketService.generateApiToken();
            return ResponseEntity.ok(apiToken);
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of(
                            "error", "Failed to generate API token",
                            "details", e.getMessage()));
        }
    }


    @GetMapping("/pickup")
    public ResponseEntity<?> getPickupLocations() {
        try {
            Object response = shipRocketService.getPickupLocations();
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to fetch pickup locations",
                            "details", e.getMessage()));
        }
    }

    @PostMapping("/orders")
    public ResponseEntity<?> createOrder(@RequestBody CreateOrder createOrder, @RequestParam String courier_id) {
        try {
            Object response = shipRocketService.createOrder(createOrder, courier_id);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to create order", "details", e.getMessage()));
        }
    }

    @PostMapping("/courier/assign")
    public ResponseEntity<?> assignCourier(@RequestBody AssignAWBRequestDto assignAWBRequestDto) {
        try {
            Object response = shipRocketService.assignCourier(assignAWBRequestDto);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to assign courier", "details", e.getMessage()));
        }
    }

    @PostMapping("/get-api-token")
    public ResponseEntity<?> getApiToken() {
        try {
            ApiTokenResponseDto apiToken = shipRocketService.getAccessToken();
            return ResponseEntity.ok(apiToken);
        } catch (Exception e) {
            return ResponseEntity
                    .status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of(
                            "error", "Failed to Send API token",
                            "details", e.getMessage()));
        }
    }


}
