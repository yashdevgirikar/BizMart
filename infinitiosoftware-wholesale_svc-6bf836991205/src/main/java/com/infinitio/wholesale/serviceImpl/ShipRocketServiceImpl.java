package com.infinitio.wholesale.serviceImpl;


import com.fasterxml.jackson.databind.ObjectMapper;
import com.infinitio.wholesale.config.FirebaseConfig;
import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.OrderActivityDto;
import com.infinitio.wholesale.dto.ShiprocketDtos.requests.AssignAWBRequestDto;
import com.infinitio.wholesale.dto.ShiprocketDtos.requests.CreateOrder;
import com.infinitio.wholesale.dto.ShiprocketDtos.requests.orderItems;
import com.infinitio.wholesale.dto.ShiprocketDtos.responses.CreateOrderResponse;
import com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB.AWBResponse;
import com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB.RootAWBResponse;
import com.infinitio.wholesale.dto.response.ApiTokenResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.OrderActivityResponseDto;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.*;
import com.infinitio.wholesale.repository.*;
import com.infinitio.wholesale.service.ShipRocketService;
import jakarta.annotation.PostConstruct;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;


import java.sql.Ref;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.*;
import java.util.concurrent.ExecutionException;

@Service
public class ShipRocketServiceImpl implements ShipRocketService {


    private final String createOrderURL = "https://apiv2.shiprocket.in/v1/external/orders/create/adhoc";
    private final String assignAWBURL = "https://apiv2.shiprocket.in/v1/external/courier/assign/awb";


    private final String createReturnOrderURL = "https://apiv2.shiprocket.in/v1/external/orders/create/return";
    private final String assignAWBForReturn = "https://apiv2.shiprocket.in/v1/external/courier/assign/awb";

    private final FirebaseConfig firebaseRemoteConfigService;
    private final Logger logger = LoggerFactory.getLogger(ShipRocketServiceImpl.class);
    private final OrderRepository orderRepository;
    private final OrderActivityRepository orderActivityRepository;
    private final RefreshTokenRepository refreshTokenRepository;
    private final OrderItemRepository orderItemRepository;

    @Autowired
    public ShipRocketServiceImpl(FirebaseConfig firebaseRemoteConfigService, OrderRepository orderRepository, OrderActivityRepository orderActivityRepository, RefreshTokenRepository refreshTokenRepository, OrderItemRepository orderItemRepository) {
        this.firebaseRemoteConfigService = firebaseRemoteConfigService;
        this.orderRepository = orderRepository;
        this.orderActivityRepository = orderActivityRepository;
        this.refreshTokenRepository = refreshTokenRepository;
        this.orderItemRepository = orderItemRepository;
    }

    @Override
    public void saveDataToFirebase(String orderId, String awbCode, String currentStatus) {
        Map<String, Object> data = new HashMap<>();
        data.put("order_id", orderId);
        data.put("awb_code", awbCode);
        data.put("current_status", currentStatus);
//        db.collection("shipments").document(orderId).set(data);
    }

    @Override
    public ApiToken generateApiToken() throws Exception {
//        String email = firebaseRemoteConfigService.getEmail();
//        String password = firebaseRemoteConfigService.getPassword();

        String email = "infinitiofigma@gmail.com";
        String password = "@VNAWryj^xg5!obz";

//        String email = "arkhetre110702@gmail.com";
//        String password = "LzfO9a^BGmYGxjgi";

        String token = firebaseRemoteConfigService.createTokenWithEmailAndPassword(email, password);

        LocalDateTime now = LocalDateTime.now();
        LocalDateTime expiration = now.plusDays(9);

        RefreshToken refreshToken = new RefreshToken();
        refreshToken.setToken(token);
        refreshToken.setExpiryDate(expiration.atZone(ZoneId.systemDefault()).toInstant());
        refreshToken.setShipRocketToken(Boolean.TRUE);

        refreshTokenRepository.save(refreshToken);


        logger.info("Token generated successfully: {}", token);

        return new ApiToken(token, now, expiration);
    }

    @Override
    @Transactional
    public void saveDataOfWebhook(Map<String, Object> payload) throws ExecutionException, InterruptedException, ValidationException {
        logger.info("Webhook payload: {}", payload);

        String orderId = String.valueOf(payload.get("order_id"));

        List<Map<String, Object>> scansPayload = (List<Map<String, Object>>) payload.get("scans");

        if (scansPayload != null && !scansPayload.isEmpty()) {
            Order order = orderRepository.findByOrderIdAndActiveInd(orderId, ActiveInd.A)
                    .orElseThrow(() -> new RuntimeException("Order not found"));

            for (Map<String, Object> scan : scansPayload) {
                OrderActivity activity = OrderActivity.builder()
                        .activity((String) scan.get("activity"))
                        .date((String) scan.get("date"))
                        .location((String) scan.get("location"))
                        .srStatus((String) scan.get("sr-status"))
                        .srStatusLabel((String) scan.get("sr-status-label"))
                        .status((String) scan.get("status"))
                        .order(order)
                        .activeInd(ActiveInd.A)
                        .build();

                orderActivityRepository.save(activity);
            }
            logger.info("Saved {} OrderActivity records for Order {}", scansPayload.size(), orderId);
        } else {
            throw new ValidationException("No scans found in webhook");
        }
        logger.info("Order data updated successfully");
    }


    @PostConstruct
    public void init() throws Exception {
        try {
//            generateApiToken();
        } catch (Exception e) {
            logger.info(" Exception occur in FirebaseConfig while Generating token {} :", e.getMessage());
        }
    }

    @Override
    public OrderActivityResponseDto getOrderActivity(String orderId) {

        Order order = orderRepository.findByOrderIdAndActiveInd(orderId, ActiveInd.A)
                .orElseThrow(() -> new RuntimeException("Order not found"));

        List<OrderActivity> activities = orderActivityRepository.findByOrder_OrderIdOrderByCreatedDateDesc(order.getOrderId());

        List<OrderActivityDto> dtoList = activities.stream()
                .map(this::mapToDto)
                .toList();

        if (dtoList.isEmpty() || dtoList == null) {
            return OrderActivityResponseDto.builder()
                    .orderActivityDtoList(dtoList)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(Constants.NO_RECORD_FOUND)
                            .build())
                    .build();
        }

        logger.info("Order Activity log : {}", dtoList);

        return OrderActivityResponseDto.builder()
                .orderActivityDtoList(dtoList)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message(Constants.SUCCESS)
                        .build())
                .build();
    }

    // accessing api from the flutter
    @Override
    public Map<String, Object> getPickupLocations() throws Exception {
        String token = getValidToken();
        String url = "https://apiv2.shiprocket.in/v1/external/settings/company/pickup";

        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(token);

        HttpEntity<String> request = new HttpEntity<>(headers);
        RestTemplate restTemplate = new RestTemplate();

        ResponseEntity<Map> response =
                restTemplate.exchange(url, HttpMethod.GET, request, Map.class);

        return response.getBody();
    }

    /**
     * @param createOrder
     * @return
     * @throws Exception
     */
    @Override
    public RootAWBResponse createOrder(CreateOrder createOrder, String courier_id) throws Exception {


        try {

            Optional<Order> orderOptional = orderRepository.findByOrderIdAndActiveInd(createOrder.getOrder_id(), ActiveInd.A);

            if (orderOptional.isEmpty()) {
                return RootAWBResponse.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("Order Not Found , Invalid OrderId")
                                .build())
                        .build();

            }
            Order orderEntity = orderOptional.get();

            createOrder.setOrder_date(java.time.LocalDateTime.now().format(java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")));
            createOrder.setShipping_is_billing(true);

            List<OrderItem> orderItemList = this.orderItemRepository.findByOrder_OrderId(orderOptional.get().getOrderId());

            if (orderItemList.isEmpty()) {
                return RootAWBResponse.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("OrderItems Not Found , Invalid OrderId")
                                .build())
                        .build();
            }


            Address address = orderOptional.get().getAddress();

            if (Objects.isNull(address)) {
                return RootAWBResponse.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("Address Not Found")
                                .build())
                        .build();
            }

            User user = orderOptional.get().getUser();

            if (Objects.isNull(user)) {
                return RootAWBResponse.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("User Not Found")
                                .build())
                        .build();
            }


            createOrder.setBilling_address(address.getBuilding());
            createOrder.setBilling_address_2(address.getLocality());
            createOrder.setBilling_city(address.getCity());
            createOrder.setBilling_country("India");
            createOrder.setBilling_state(address.getState());
            createOrder.setBilling_pincode(Integer.parseInt(address.getPincode()));

            createOrder.setBilling_customer_name(user.getFirstName());
            createOrder.setBilling_last_name(user.getLastName());
            createOrder.setBilling_email(user.getEmail());
            createOrder.setBilling_phone(user.getMobileNumber());
            createOrder.setPayment_method("COD");

            createOrder.setShipping_charges(0);
            createOrder.setGiftwrap_charges(0);
            createOrder.setTransaction_charges(0);
            createOrder.setTotal_discount(0);
            createOrder.setSub_total(orderOptional.get().getSubAmount());

            if (createOrder.getSub_total() == null) {
                createOrder.setSub_total(150D);
            }


            createOrder.setOrder_items(populateOrdersFromOrder(orderItemList));


            String token = getValidToken();
            String url = "https://apiv2.shiprocket.in/v1/external/orders/create/adhoc";

            HttpHeaders headers = new HttpHeaders();
            headers.setBearerAuth(token);
            headers.setContentType(MediaType.APPLICATION_JSON);

            HttpEntity<CreateOrder> request = new HttpEntity<>(createOrder, headers);
            RestTemplate restTemplate = new RestTemplate();

            ResponseEntity<Map> response =
                    restTemplate.exchange(url, HttpMethod.POST, request, Map.class);

//            logger.info(; response.getBody();
            if (!response.getStatusCode().equals(HttpStatusCode.valueOf(200))) {

                return RootAWBResponse.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("Failed")
                                .build())
                        .build();

            }

            Map responseBody = response.getBody();

            String shipmentId = responseBody.get("shipment_id").toString();
            String status = responseBody.get("status").toString();

            orderEntity.setShipment_Id(shipmentId);
            orderEntity.setOrderStatus(status);

            this.orderRepository.save(orderEntity);


            logger.info("Body : {}", responseBody);


            logger.info("Response of Creating Order  : {}", response.getBody());


            String assignURL = "https://apiv2.shiprocket.in/v1/external/courier/assign/awb";

            HttpHeaders headers1 = new HttpHeaders();
            headers1.setBearerAuth(token);
            headers.setContentType(MediaType.APPLICATION_JSON);

            AssignAWBRequestDto assignAWBRequestDto = new AssignAWBRequestDto();
            assignAWBRequestDto.setCourier_id(courier_id);
            assignAWBRequestDto.setShipment_id(shipmentId);


            HttpEntity<AssignAWBRequestDto> assignRequest = new HttpEntity<>(assignAWBRequestDto, headers1);
            RestTemplate restTemplate1 = new RestTemplate();

            ResponseEntity<Map<String, Object>> assignAwbResponse =
                    restTemplate1.exchange(assignURL, HttpMethod.POST, assignRequest,
                            new ParameterizedTypeReference<Map<String, Object>>() {
                            });


            logger.info("assignAwbResponse : {} ", assignAwbResponse);


            logger.info("assignAwbResponse Body : {}", assignAwbResponse.getBody());

            if (assignAwbResponse.getStatusCode().equals(HttpStatusCode.valueOf(200))) {

                Map awbAssignBody = assignAwbResponse.getBody();
                Map awbAssignResponse = (Map) awbAssignBody.get("response");
                Map awbData = (Map) awbAssignResponse.get("data");

                try {

                    logger.info("Inside try ");

                    RootAWBResponse rootAWBResponse = new RootAWBResponse();
                    assert awbAssignBody != null;
                    rootAWBResponse.setAwb_assign_status((Integer) awbAssignBody.get("awb_assign_status"));
                    logger.info("After conversion 1  ");
                    String valurStr = String.valueOf(awbAssignBody.get("response"));
                    ObjectMapper mapper = new ObjectMapper();
                    AWBResponse awbResponse = mapper.readValue(valurStr, AWBResponse.class);

                    logger.info("AWB Response : {}", awbResponse.getData().getCourier_name());
                    rootAWBResponse.setResponse((AWBResponse) awbAssignBody.get("response"));

                    logger.info("After conversion 2  ");

                    orderEntity.setAwb_code(rootAWBResponse.getResponse().getData().getAwb_code());
                    orderEntity.setCourier_company_id(String.valueOf(rootAWBResponse.getResponse().getData().getCourier_company_id()));
                    orderEntity.setCourier_name(rootAWBResponse.getResponse().getData().getCourier_name());
                    logger.info("After conversion 3  ");

                    this.orderRepository.save(orderEntity);
                } catch (Exception e) {

                    logger.info("Exception at line 369 : {}", e.getLocalizedMessage());

                    orderEntity.setAwb_code(String.valueOf(awbData.get("awb_code")));

                    logger.info("Catch After conversion awb_code :  {} ", awbData.get("awb_code"));

                    orderEntity.setCourier_company_id(String.valueOf(awbData.get("courier_company_id")));

                    logger.info("Catch After  conversion courier_company_id : {} ", awbData.get("courier_company_id"));

                    orderEntity.setCourier_name(String.valueOf(awbData.get("courier_name")));
                    logger.info("Catch After  conversion courier_name : {} ", awbData.get("courier_name"));


                    this.orderRepository.save(orderEntity);

                } finally {
                    return null;
                }


            }


            return null;


//            return GenericResponseDTO.builder()
//                    .success(Boolean.TRUE)
//                    .message(Constants.SUCCESS)
//                    .build();
        } catch (Exception e) {
            logger.info("Exception Occurred in createOrder");
            return null;
        }
    }

    @Override
    public Object assignCourier(AssignAWBRequestDto assignAWBRequestDto) throws Exception {
        String token = getValidToken();
        String url = "https://apiv2.shiprocket.in/v1/external/courier/assign/awb";

        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(token);
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<AssignAWBRequestDto> request = new HttpEntity<>(assignAWBRequestDto, headers);
        RestTemplate restTemplate = new RestTemplate();

        ResponseEntity<Map> response =
                restTemplate.exchange(url, HttpMethod.POST, request, Map.class);

        logger.info("assignAwbResponse : {} ", response);


        logger.info("assignAwbResponse Body : {}", response.getBody());

        if (response.getStatusCode().equals(HttpStatusCode.valueOf(200))) {

            return response.getBody();


        }


        return null;
    }

    /**
     * @return
     */
    @Override
    public ApiTokenResponseDto getAccessToken() throws Exception {

        try {
            String token = this.getValidToken();

            return ApiTokenResponseDto.builder()
                    .accessToken(token)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message(Constants.SUCCESS)
                            .build()).build();
        } catch (Exception e) {
            logger.info("Exception Occurred in getAccessToken Method : {}", e.getLocalizedMessage());
            return ApiTokenResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(Constants.FAILED)
                            .build())
                    .build();
        }


    }


    @Override
    public OrderActivityResponseDto getLatestActivityByOrder(String orderId) {
        Order order = orderRepository.findByOrderIdAndActiveInd(orderId, ActiveInd.A)
                .orElseThrow(() -> new RuntimeException("Order not found"));

        OrderActivity latestActivity = orderActivityRepository.findTopByOrder_OrderIdOrderByCreatedDateDesc(order.getOrderId())
                .orElseThrow(() -> new RuntimeException("No activity found for order"));

        return OrderActivityResponseDto.builder()
                .orderActivityDto(mapToDto(latestActivity))
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message(Constants.SUCCESS)
                        .build())
                .build();
    }

    private String getValidToken() throws Exception {
        RefreshToken latestToken = refreshTokenRepository.findTopByShipRocketTokenOrderByExpiryDateDesc(Boolean.TRUE)
                .orElse(null);

        if (latestToken == null || latestToken.getExpiryDate().isBefore(Instant.now())) {
            ApiToken apiToken = generateApiToken();
            return apiToken.getApiKey();
        }

        return latestToken.getToken();
    }


    private OrderActivityDto mapToDto(OrderActivity activity) {
        return OrderActivityDto.builder()
                .orderActivityUUID(activity.getOrderActivityUUID())
                .activity(activity.getActivity())
                .date(activity.getDate())
                .location(activity.getLocation())
                .srStatus(activity.getSrStatus())
                .srStatusLabel(activity.getSrStatusLabel())
                .status(activity.getStatus())
                .orderId(activity.getOrder() != null ? activity.getOrder().getOrderId() : null)
                .build();
    }

    private List<orderItems> populateOrdersFromOrder(List<OrderItem> orderItemListInput) {

        List<orderItems> orderItemsList = new ArrayList<>();

        orderItemListInput.forEach(item ->
                {
                    orderItemsList.add(orderItems.builder()
                            .tax(item.getProduct().getTax())
                            .sku(item.getProduct().getProductSku())
                            .name(item.getProduct().getName())
                            .units(item.getQuantity())
                            .selling_price(item.getProduct().getSellingPrice())
//                            .hsn(item.getProduct().getCategory().getHsnCode()))
                            .build());
                }


        );


        return orderItemsList;

    }
}
