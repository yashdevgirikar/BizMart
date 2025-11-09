package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.ShiprocketDtos.requests.AssignAWBRequestDto;
import com.infinitio.wholesale.dto.ShiprocketDtos.requests.CreateOrder;
import com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB.RootAWBResponse;
import com.infinitio.wholesale.dto.response.ApiTokenResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.OrderActivityResponseDto;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.ApiToken;

import java.util.Map;
import java.util.concurrent.ExecutionException;

public interface ShipRocketService {

    void saveDataToFirebase(String orderId, String awbCode, String currentStatus);

    ApiToken generateApiToken() throws Exception;


    void saveDataOfWebhook(Map<String, Object> payload) throws ExecutionException, InterruptedException, ValidationException;

    OrderActivityResponseDto getOrderActivity(String orderId);

    OrderActivityResponseDto getLatestActivityByOrder(String orderId);

    Map<String, Object> getPickupLocations() throws Exception;

    RootAWBResponse createOrder(CreateOrder createOrder, String courier_id) throws Exception;

    Object assignCourier(AssignAWBRequestDto assignAWBRequestDto) throws Exception;

    ApiTokenResponseDto getAccessToken() throws Exception;
}
