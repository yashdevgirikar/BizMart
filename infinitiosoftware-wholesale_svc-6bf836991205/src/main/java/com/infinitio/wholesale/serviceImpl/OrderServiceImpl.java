package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.*;
import com.infinitio.wholesale.dto.request.OrderRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.ModelDto;
import com.infinitio.wholesale.dto.response.OrderResponseDto;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.*;
import com.infinitio.wholesale.repository.*;
import com.infinitio.wholesale.service.OrderService;
import com.infinitio.wholesale.utility.OrderStatus;
import jakarta.persistence.Column;
import org.modelmapper.ModelMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class OrderServiceImpl implements OrderService {

    private static final Logger log = LoggerFactory.getLogger(OrderServiceImpl.class);
    private final UserRepository userRepository;
    private final CartRepository cartRepository;
    private final OrderRepository orderRepository;
    private final AddressRepository addressRepository;
    private final OrderItemRepository orderItemRepository;

    public OrderServiceImpl(UserRepository userRepository, CartRepository cartRepository, OrderRepository orderRepository, AddressRepository addressRepository, OrderItemRepository orderItemRepository) {
        this.userRepository = userRepository;
        this.cartRepository = cartRepository;
        this.orderRepository = orderRepository;
        this.addressRepository = addressRepository;
        this.orderItemRepository = orderItemRepository;
    }

    @Override
    @Transactional
    public OrderResponseDto createOrder(OrderRequestDto requestDto) {
        User user = userRepository.findById(requestDto.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        List<Cart> carts = cartRepository.findAllById(requestDto.getCartIdList());

        if (carts == null || carts.isEmpty()) {
            throw new RuntimeException("Cart is empty");
        }

        User seller = userRepository.findById(requestDto.getSellerId())
                .orElseThrow(() -> new RuntimeException("Seller not found"));


        Optional<Address> addressOptional = this.addressRepository.findByAddressIdAndActiveInd(requestDto.getAddressId(), ActiveInd.A);

        if (addressOptional.isEmpty()) {
            throw new IllegalArgumentException("Address not found");
        }

        Order order = new Order();
        order.setUser(user);
        order.setAddress(addressOptional.get());
        order.setActiveInd(ActiveInd.A);
        order.setSeller(seller);
        order.setOrderStatus(OrderStatus.RECEIVED.toString());

        List<OrderItem> items = new ArrayList<>();
        double totalAmount = 0.0;
        int totalQuantity = 0;

        for (Cart cart : carts) {
            if (cart.getModels() == null || cart.getModels().isEmpty()) {
                continue;
            }

            for (CartModel cm : cart.getModels()) {
                OrderItem item = new OrderItem();
                item.setOrder(order);
                item.setProduct(cart.getProduct());
                item.setProductModel(cm.getProductModel());
                item.setQuantity(cm.getQuantity());
                item.setPrice(cart.getProduct().getSellingPrice().doubleValue());
                item.setComment("Order Item of Username : " + user.getUserName());
//                item.setActiveInd(ActiveInd.A);
                items.add(item);

                cm.setOrderItem(item);
                if (item.getCartModels() == null) {
                    item.setCartModels(new ArrayList<>());
                }
                item.getCartModels().add(cm);
                items.add(item);

                totalAmount += item.getPrice() * cm.getQuantity();
                totalQuantity += cm.getQuantity();
            }

            cart.setActiveInd(ActiveInd.I);
        }

        if (items.isEmpty()) {
            throw new RuntimeException("Selected carts do not have items");
        }

        cartRepository.saveAll(carts);
        order.setItems(items);
        order.setTotalQuantity(totalQuantity);
        order.setTotalAmount(totalAmount);

        order.setComment("Order of Username : " + user.getUserName() + " , Seller username : " + seller.getUserName());

        Order savedOrder = orderRepository.save(order);

        return OrderResponseDto.builder()
                .orderDto(mapToOrderDtoWithoutProductImages(savedOrder))
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("Orders Placed successfully")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    /**
     * @param orderId
     * @param status
     * @return
     */
    @Override
    public OrderResponseDto changeOrderStatus(String orderId, String status) {
        Optional<Order> orderOptional;
        try{
            orderOptional = orderRepository.findByOrderIdAndActiveInd(orderId,ActiveInd.A);
            if (orderOptional.isEmpty()) {
                throw new IllegalArgumentException("Order Not found");
            }

        }catch (Exception e){
            return OrderResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getLocalizedMessage())
                            .build())
                    .build();
        }
        Order order = orderOptional.get();
        order.setOrderStatus(status);
        orderRepository.save(order);


        OrderDto orderDto = mapToOrderDtoWithImages(order);

        return OrderResponseDto.builder()
                .orderDto(orderDto)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message(Constants.SUCCESS)
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }


    @Override
    public OrderResponseDto getOrdersByUser(String userId,String status, int page, int size) {
        Page<Order> orders = orderRepository.findByUser_UserIdAndOrderStatusAndActiveInd(userId,status, ActiveInd.A,
                PageRequest.of(page, size, Sort.by("createdDate").descending()));

        List<OrderDto> orderDtoList = orders.stream()
                .map(this::mapToOrderDtoWithoutProductImages)
                .toList();

        if (orderDtoList.isEmpty()) {
            return OrderResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message("Orders not found")
                            .success(Boolean.TRUE)
                            .build())
                    .build();
        }

        return OrderResponseDto.builder()
                .orderDtoList(orderDtoList)
                .totalElements(orders.getTotalElements())
                .totalPages(orders.getTotalPages())
                .size(orders.getSize())
                .number(orders.getNumber())
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("Orders fetched successfully")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    /**
     * @param orderId
     * @return
     */
    @Override
    public OrderResponseDto getSpecificOrderById(String orderId) {
        try {

            Optional<Order> orderOptional = this.orderRepository.findByOrderIdAndActiveInd(orderId, ActiveInd.A);

            if (orderOptional.isEmpty()) {
                throw new IllegalArgumentException("Order Not found");
            }

            OrderDto orderDto = mapToOrderDtoWithImages(orderOptional.get());

            return OrderResponseDto.builder()
                    .orderDto(orderDto)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in getSpecificOrderById : {} ", e.getLocalizedMessage());
            return OrderResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getLocalizedMessage())
                            .build())
                    .build();
        }
    }

    /**
     * @param orderRequestDto
     * @return
     */
    @Override
    public OrderResponseDto getAllOrdersForShowingSeller(OrderRequestDto orderRequestDto) {
        try {
            Page<Order> orders = orderRepository.findBySeller_UserIdAndOrderStatusAndActiveInd(orderRequestDto.getUserId(),orderRequestDto.getOrderStatus(), ActiveInd.A,
                    PageRequest.of(orderRequestDto.getPageNo(), orderRequestDto.getPageSize(), Sort.by("createdDate").descending()));

            List<OrderDto> orderDtoList = orders.getContent().stream()
                    .map(this::mapToOrderDtoWithoutProductImages)
                    .collect(Collectors.toList());

            return OrderResponseDto.builder()
                    .orderDtoList(orderDtoList)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in getAllOrdersForShowingSeller : {} ", e.getLocalizedMessage());
            return OrderResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getLocalizedMessage())
                            .build())
                    .build();
        }
    }

    /**
     * @param orderItemId
     * @return
     */
    @Override
    public GenericResponseDTO deleteOrderItemById(String orderItemId) {
        try {


            Optional<OrderItem> orderItemOptional = this.orderItemRepository.findById(orderItemId);

            if (orderItemOptional.isEmpty()) {
                return GenericResponseDTO.builder()
                        .success(Boolean.FALSE)
                        .message("Order Item of UUID Not Found : " + orderItemId)
                        .build();
            }


            OrderItem orderItemEntity = orderItemOptional.get();

            Order order = orderItemEntity.getOrder();

            order.setTotalQuantity(order.getTotalQuantity() - orderItemEntity.getQuantity());
            order.setTotalAmount(order.getTotalAmount() - (orderItemEntity.getPrice() * orderItemEntity.getQuantity()));


            orderItemEntity.setActiveInd(ActiveInd.I);
            orderItemEntity.setComment("Deleted Order Item !");

            this.orderItemRepository.save(orderItemEntity);
            this.orderRepository.save(order);

            return GenericResponseDTO.builder()
                    .success(Boolean.TRUE)
                    .message("Deleted Order Item Successfully !")
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in deleteOrderItemById : {}", e.getLocalizedMessage());
            return GenericResponseDTO.builder()
                    .success(Boolean.FALSE)
                    .message(e.getLocalizedMessage())
                    .build();
        }
    }

    private OrderDto mapToOrderDtoWithoutProductImages(Order order) {
        List<OrderItemDto> itemDtoList = order.getItems().stream().filter(orderItem -> ActiveInd.A.equals(orderItem.getActiveInd())).map(i ->
                        OrderItemDto.builder()
                                .productId(i.getProduct().getProductId())
                                .productName(i.getProduct().getName())
                                .productModelId(i.getProductModel().getId())
                                .productModelName(i.getProductModel().getName())
                                .productDto(mapToDto(i.getProduct()))
                                .cartModelDtoList(toDtoList(i.getCartModels()))

//                        .imageDto(ImageDto.builder()
//                                .fileName(i.getProduct().getProductImages().get(0).getFileName())
//                                .fileData(ImageServiceImpl.decompressByte(i.getProduct().getProductImages().get(0).getImagePicByte()))
//                                .type(i.getProduct().getProductImages().get(0).getType())
//                                .build())
                                .quantity(i.getQuantity())
                                .price(i.getPrice())
                                .build())
                .toList();

        AddressDto addressDto = new AddressDto();
        if (order.getAddress() != null) {
            BeanUtils.copyProperties(order.getAddress(), addressDto);
            addressDto.setId(order.getAddress().getAddressId());
        }


        return OrderDto.builder()
                .orderId(order.getOrderId())
                .userId(order.getUser().getUserId())
                .totalQuantity(order.getTotalQuantity())
                .totalAmount(order.getTotalAmount())
                .addressDto(addressDto)
                .items(itemDtoList)
                .build();
    }

    public static List<CartModelDto> toDtoList(List<CartModel> entities) {

        try {

            List<CartModelDto> cartModelDtoList = entities.stream()
                    .map(OrderServiceImpl::toDto)
                    .collect(Collectors.toList());

            return cartModelDtoList;
        } catch (Exception e) {
            log.info("Exception Occurred in Method cartModelDtoList : {}", e.getLocalizedMessage());
            return List.of();
        }
    }

    public static CartModelDto toDto(CartModel entity) {
        if (entity == null) {
            return null;
        }
        return CartModelDto.builder()
                .cartModelId(entity.getCartModelId())
                .productModelId(entity.getProductModel().getId())
                .productModelName(entity.getProductModel().getName())
                .quantity(entity.getQuantity())
                .build();
    }

    private OrderDto mapToOrderDtoWithImages(Order order) {
        List<OrderItemDto> itemDtoList = order.getItems().stream().filter(orderItem -> ActiveInd.A.equals(orderItem.getActiveInd())).map(i ->
                        OrderItemDto.builder()
                                .productId(i.getProduct().getProductId())
                                .productName(i.getProduct().getName())

                                .productModelId(i.getProductModel().getId())
                                .productModelName(i.getProductModel().getName())
                                .productDto(convertToProductDtoWithAllImages(i.getProduct()))
//                                .cartModelDtoList(CartServiceImpl.)
//                        .imageDto(ImageDto.builder()
//                                .fileName(i.getProduct().getFileName())
//                                .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
//                                .type(image.getType())
//                                .build());)
                                .orderItemId(i.getId())
                                .quantity(i.getQuantity())
                                .price(i.getPrice())
                                .build())
                .toList();

        AddressDto addressDto = new AddressDto();
        if (order.getAddress() != null) {
            BeanUtils.copyProperties(order.getAddress(), addressDto);
            addressDto.setId(order.getAddress().getAddressId());
        }


        return OrderDto.builder()
                .orderId(order.getOrderId())
                .userId(order.getUser().getUserId())
                .totalQuantity(order.getTotalQuantity())
                .addressDto(addressDto)
                .subAmount(order.getSubAmount())
                .deliveryCharges(order.getDeliveryCharges())
                .orderStatus(order.getOrderStatus())
                .paymentMethod(order.getPaymentMethod())

                .totalAmount(order.getTotalAmount())
                .items(itemDtoList)
                .build();
    }


    private ProductDto mapToDto(Product product) {
        return ProductDto.builder()
                .id(product.getProductId())
                .name(product.getName())
                .sellingPrice(product.getSellingPrice())
                .MRP(product.getMrp())
                .moq(product.getMoq())

                .modelList(product.getModelList() != null
                        ? product.getModelList().stream()
                        .map(m -> ModelDto.builder()
                                .id(m.getId())
                                .name(m.getName())
                                .build())
                        .collect(Collectors.toList())
                        : null)
                .rating(product.getRating())
                .build();
    }


    private ProductDto convertToProductDtoWithAllImages(Product product) {
        try {
            ProductDto productDto = ProductDto.builder()
                    .id(product.getProductId())
                    .name(product.getName())
//                    .category(buildCategoryDto(product.getCategory()))
//                    .subcategory(product.getSubcategory() != null ? buildSubCategoryDto(product) : null)
                    .sellingPrice(product.getSellingPrice())
                    .MRP(product.getMrp())
                    .moq(product.getMoq())

                    .tax(product.getTax())
                    .productSku(product.getProductSku())
                    .stockQuantity(product.getStockQuantity())
                    .weightInGrams(product.getWeightInGrams())
                    .visibleStatus(product.getVisibleStatus())
                    .description(product.getDescription())


                    .modelList(product.getModelList() != null
                            ? product.getModelList().stream()
                            .map(m -> ModelDto.builder()
                                    .id(m.getId())
                                    .name(m.getName())
                                    .build())
                            .collect(Collectors.toList())
                            : null)
                    .rating(product.getRating())
                    .build();

            if (!Objects.isNull(product.getProductImages())) {

                List<ImageDto> productImages = new ArrayList<>();

                for (Image image : product.getProductImages()) {
                    if (image.getActiveInd().equals(ActiveInd.A)) {
                        productImages.add(ImageDto.builder()
                                .fileName(image.getFileName())
                                .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
                                .type(image.getType())
                                .build());
                    }
                }
                productDto.setImageDtoList(productImages);
            }

            return productDto;

        } catch (Exception e) {
            log.info("Exception Occurred in converting Product Dto : line 322 : {}", e.getLocalizedMessage());
            return ProductDto.builder().build();
        }
    }




}
