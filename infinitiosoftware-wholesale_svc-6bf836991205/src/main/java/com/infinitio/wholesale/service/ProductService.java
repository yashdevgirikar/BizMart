package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.PagedResponse;
import com.infinitio.wholesale.dto.request.PaginationRequestDto;
import com.infinitio.wholesale.dto.request.ProductRequestDto;
import com.infinitio.wholesale.dto.ProductDto;
import com.infinitio.wholesale.dto.response.ModelDto;
import com.infinitio.wholesale.dto.response.ProductResponseDto;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.Product;
import com.infinitio.wholesale.model.ProductModel;

import java.util.List;

public interface ProductService {

    ProductResponseDto createProduct(ProductDto dto);

    List<ModelDto> saveProductModels(List<ModelDto> modelDtoList, Product product);

    List<ModelDto> updateProductModels(List<ModelDto> modelDtoList, Product product);

    ProductResponseDto updateProduct(ProductDto dto) throws ValidationException;

    ProductResponseDto getProduct(String id);

    ProductResponseDto getAllProducts();

    ProductResponseDto deleteProduct(String id) throws ValidationException;

    ProductResponseDto getProductList(PaginationRequestDto paginationRequestDto);

    ProductResponseDto getRandomProductsWithOrWithoutCategory(ProductRequestDto productRequestDto);


    ProductResponseDto getAllProductsOfASpecificSeller(PaginationRequestDto paginationRequestDto);

}
