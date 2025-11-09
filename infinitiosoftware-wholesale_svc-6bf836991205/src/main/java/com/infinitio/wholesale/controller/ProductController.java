package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.PageRequestDto;
import com.infinitio.wholesale.dto.PagedResponse;
import com.infinitio.wholesale.dto.ProductDto;
import com.infinitio.wholesale.dto.request.PaginationRequestDto;
import com.infinitio.wholesale.dto.request.ProductRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.ProductResponseDto;
import com.infinitio.wholesale.service.ProductService;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/products")
@RequiredArgsConstructor
public class ProductController {

    private static final Logger log = LoggerFactory.getLogger(ProductController.class);
    private final ProductService productService;

    @PostMapping("/createProduct")
    public ResponseEntity<ProductResponseDto> create(@RequestBody ProductDto dto) {
        try {
            return ResponseEntity.ok(productService.createProduct(dto));
        } catch (Exception e) {
            return ResponseEntity.ok(ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(false)
                            .message(e.getMessage())
                            .build())
                    .build());
        }
    }

    @PostMapping("/updateProduct")
    public ResponseEntity<ProductResponseDto> updateProduct(@RequestBody ProductDto dto) {
        try {
            return ResponseEntity.ok(productService.updateProduct(dto));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(ProductResponseDto.builder()
                            .genericResponseDTO(GenericResponseDTO.builder()
                                    .success(Boolean.FALSE)
                                    .message(e.getMessage())
                                    .build())
                            .build());

        }
    }

    @GetMapping("/get-product-by-id")
    public ResponseEntity<ProductResponseDto> getProduct(@RequestParam String productId) {
        try {
            return ResponseEntity.ok(productService.getProduct(productId));
        } catch (Exception e) {
            log.info("Exception Occurred in getProduct for Product : {} , Exception : {}", productId, e.getLocalizedMessage());
            return ResponseEntity.ok(ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build());
        }
    }

    @GetMapping
    public ResponseEntity<ProductResponseDto> getAll() {
        try {
            return ResponseEntity.ok(productService.getAllProducts());
        } catch (Exception e) {
            return ResponseEntity.ok(ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(false)
                            .message(e.getMessage())
                            .build())
                    .build());
        }
    }

    @DeleteMapping("/deleteProduct")
    public ResponseEntity<ProductResponseDto> deleteProduct(@RequestParam String id) {
        try {
            return ResponseEntity.ok(productService.deleteProduct(id));
        } catch (Exception e) {
            return ResponseEntity.ok(ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(false)
                            .message("Failed to delete product")
                            .build())
                    .build());
        }
    }

    @PostMapping("/get-products-paginated")
    public ResponseEntity<ProductResponseDto> getProductList(@RequestBody PaginationRequestDto paginationRequestDto) {
        return ResponseEntity.ok(productService.getProductList(paginationRequestDto));
    }


    @PostMapping("/get-products-by-seller-paginated")
    public ResponseEntity<ProductResponseDto> getProductsBySeller(@RequestBody PaginationRequestDto paginationRequestDto) {
        return ResponseEntity.ok(productService.getAllProductsOfASpecificSeller(paginationRequestDto));
    }


    @PostMapping("/get-random-products")
    public ResponseEntity<ProductResponseDto> getRandomProductsWithOrWithoutProduct(@RequestBody ProductRequestDto request) {
        ProductResponseDto productResponseDto = productService.getRandomProductsWithOrWithoutCategory(request);
        return ResponseEntity.ok(productResponseDto);
    }


}

