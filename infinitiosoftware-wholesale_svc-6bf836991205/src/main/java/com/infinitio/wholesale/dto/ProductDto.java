package com.infinitio.wholesale.dto;

import com.infinitio.wholesale.dto.response.ModelDto;
import lombok.Builder;
import lombok.Data;

import java.math.BigDecimal;
import java.util.List;

@Data
@Builder
public class ProductDto {
    private String id;
    private String name;
    private CategoryDto category;
    private CategoryDto subcategory;

    private String categoryId;
    private String subCategoryId;
    private List<String> imageUrls;
    private BigDecimal sellingPrice;
    private BigDecimal MRP;
    private Integer moq;
    private List<ModelDto> modelList;

    private List<ModelDto> oldModelsToBeUpdated;

    private Double rating;

    // this one for single image
    private ImageDto imageDto;

    // if fetched specific product then to fetch all the images of that product
    private List<ImageDto> imageDtoList;


    private Double tax;
    private String productSku;
    private Integer stockQuantity;
    private Double weightInGrams;
    private String visibleStatus;
    private String description;


    //   when creating the product , this field is  required  as the seller is verified
//    and attached to the product
    private String sellerId;


}
