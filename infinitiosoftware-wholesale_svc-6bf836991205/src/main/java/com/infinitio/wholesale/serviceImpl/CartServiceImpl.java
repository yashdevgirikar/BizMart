package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.dto.CartDto;
import com.infinitio.wholesale.dto.CartModelDto;
import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.ProductDto;
import com.infinitio.wholesale.dto.request.CartModelRequestDto;
import com.infinitio.wholesale.dto.request.CartRequestDto;
import com.infinitio.wholesale.dto.response.CartResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.*;
import com.infinitio.wholesale.repository.*;
import com.infinitio.wholesale.service.CartService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.UUID;

@Service
public class CartServiceImpl implements CartService {

    private static final Logger log = LoggerFactory.getLogger(CartServiceImpl.class);
    private final CartRepository cartRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final ProductModelRepository productModelRepository;
    private final CartModelRepository cartModelRepository;

    public CartServiceImpl(CartRepository cartRepository, UserRepository userRepository, ProductRepository productRepository, ProductModelRepository productModelRepository, CartModelRepository cartModelRepository) {
        this.cartRepository = cartRepository;
        this.userRepository = userRepository;
        this.productRepository = productRepository;
        this.productModelRepository = productModelRepository;
        this.cartModelRepository = cartModelRepository;
    }

    @Override
    public CartResponseDto addToCart(CartRequestDto cartRequestDto) {
        User user = userRepository.findById(cartRequestDto.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        Product product = productRepository.findById(cartRequestDto.getProductId())
                .orElseThrow(() -> new RuntimeException("Product not found"));

        List<Cart> cartList = cartRepository.findByProduct_ProductIdAndActiveInd(product.getProductId(), ActiveInd.A);
        Cart cart = new Cart();

        cart.setUser(user);
        cart.setProduct(product);
        cart.setActiveInd(ActiveInd.A);

        List<CartModel> cartModels = cart.getModels() != null ? new ArrayList<>(cart.getModels()) : new ArrayList<>();

        for (CartModelRequestDto modelReq : cartRequestDto.getModels()) {
            ProductModel productModel = productModelRepository.findById(modelReq.getProductModelId())
                    .orElseThrow(() -> new RuntimeException("ProductModel not found"));

            CartModel existingModel = cartModels.stream()
                    .filter(cm -> cm.getProductModel().getId().equals(modelReq.getProductModelId()))
                    .findFirst()
                    .orElse(null);

            if (existingModel != null) {
                existingModel.setQuantity(existingModel.getQuantity() + modelReq.getQuantity());
            } else {
                CartModel cartModel = new CartModel();
                cartModel.setProductModel(productModel);
                cartModel.setQuantity(modelReq.getQuantity());
                cartModel.setCart(cart);
//                cartModel.setActiveInd(ActiveInd.A);
                cartModel.setComment("Cart Item of Username " + user.getUserName() + " ");
                cartModels.add(cartModel);
            }
        }

        int totalQuantity = cartModels.stream().mapToInt(CartModel::getQuantity).sum();

        cart.setModels(cartModels);
        cart.setTotalQuantity(totalQuantity);
        cartList.add(cart);

        Cart savedCart = cartRepository.save(cart);

        return CartResponseDto.builder()
                .cartDto(mapToCartDto(savedCart))
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("Cart updated successfully")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }


    @Override
    public CartResponseDto getCartByUser(String userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        List<Cart> cart = cartRepository.findByUser_UserIdAndActiveInd(user.getUserId(), ActiveInd.A);

        return CartResponseDto.builder()
                .cartDtoList(cart.stream().map(this::mapToCartDto).toList())
                .genericResponseDTO(new GenericResponseDTO("Cart fetched successfully", true))
                .build();
    }

    @Override
    public CartResponseDto removeCartItem(String cartId) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new RuntimeException("Cart not found"));

        if (cart.getModels().isEmpty()) {
            throw new RuntimeException("Cart is already empty");
        }

        cart.getModels().clear();
        cart.setTotalQuantity(0);
        cart.setActiveInd(ActiveInd.I);
        cartRepository.save(cart);

        return CartResponseDto.builder()
                .cartDto(mapToCartDto(cart))
                .genericResponseDTO(new GenericResponseDTO("Cart items removed successfully", true))
                .build();
    }


    @Override
    public CartResponseDto clearCart(List<String> cartIds) {
        List<Cart> cartList = cartRepository.findAllById(cartIds);

        if (cartList.isEmpty()) {
            throw new RuntimeException("No carts found to clear");
        }

        for (Cart cart : cartList) {
            cart.getModels().clear();
            cart.setTotalQuantity(0);
            cart.setActiveInd(ActiveInd.I);
        }

        List<Cart> list = cartRepository.saveAll(cartList);

        return CartResponseDto.builder()
                .cartDtoList(list.stream().map(cart -> mapToCartDto(cart)).toList())
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("Cart cleared successfully")
                        .build())
                .build();
    }

    private CartDto mapToCartDto(Cart cart) {
        List<CartModelDto> modelDtoList = cart.getModels().stream().map(m ->
                CartModelDto.builder()
                        .cartModelId(m.getCartModelId())
                        .productModelId(m.getProductModel().getId())
                        .productModelName(m.getProductModel().getName())
                        .quantity(m.getQuantity())
                        .build()
        ).toList();

        return CartDto.builder()
                .cartId(cart.getCartId())
                .userId(cart.getUser().getUserId())
                .productDto(mapToImageDto(cart.getProduct()))
                .models(modelDtoList)
                .totalQuantity(cart.getTotalQuantity())
                .build();
    }

    private ProductDto mapToImageDto(Product product) {
        if (product == null) {
            return null;
        }

        ProductDto productDto = ProductDto.builder()
                .id(product.getProductId())
                .name(product.getName())
                .sellingPrice(product.getSellingPrice())
                .MRP(product.getMrp())
                .sellerId(product.getUser().getUserId())
                .moq(product.getMoq())
                .rating(product.getRating())
                .build();


        try {
            productDto.setSellerId(product.getUser().getUserId());
        } catch (Exception e) {
            log.info("Exception Occurred in mapToImageDto : {}", e.getLocalizedMessage());
        }

        if (!Objects.isNull(product.getProductImages())) {
            for (Image image : product.getProductImages()) {
                if (image.getActiveInd().equals(ActiveInd.A)) {
                    productDto.setImageDto(ImageDto.builder()
                            .fileName(image.getFileName())
                            .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
                            .type(image.getType())
                            .build());
                    break;
                }
            }
        }

        return productDto;
    }

}
