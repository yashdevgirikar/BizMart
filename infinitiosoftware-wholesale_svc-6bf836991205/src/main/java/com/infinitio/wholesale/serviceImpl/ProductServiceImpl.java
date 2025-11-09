package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.*;
import com.infinitio.wholesale.dto.request.PaginationRequestDto;
import com.infinitio.wholesale.dto.request.ProductRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.ModelDto;
import com.infinitio.wholesale.dto.ProductDto;
import com.infinitio.wholesale.dto.response.ProductResponseDto;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.*;
import com.infinitio.wholesale.repository.CategoryRepository;
import com.infinitio.wholesale.repository.ProductModelRepository;
import com.infinitio.wholesale.repository.ProductRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.ProductService;
import com.infinitio.wholesale.utility.ValidExpression;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ProductServiceImpl implements ProductService {

    private static final Logger log = LoggerFactory.getLogger(ProductServiceImpl.class);
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    private final ProductModelRepository productModelRepository;
    private final UserRepository userRepository;


    @Override
    public ProductResponseDto createProduct(ProductDto dto) {
        Product product = new Product();
        product.setName(dto.getName());
        product.setSellingPrice(dto.getSellingPrice());
        product.setMrp(dto.getMRP());
        product.setMoq(dto.getMoq());
        product.setRating(dto.getRating());
        product.setActiveInd(ActiveInd.A);
        product.setDescription(dto.getDescription());
        product.setProductSku(dto.getProductSku());
        product.setTax(dto.getTax());
        product.setStockQuantity(dto.getStockQuantity());
        product.setWeightInGrams(dto.getWeightInGrams());
        product.setVisibleStatus(dto.getVisibleStatus());


        String categoryId = dto.getCategory().getCategoryId();
        String subCategoryId = dto.getSubcategory().getCategoryId();

        Optional<Category> categoryOptional = this.categoryRepository.findByCategoryIdAndActiveInd(categoryId, ActiveInd.A);
        Optional<Category> subCategoryOptional = this.categoryRepository.findByCategoryIdAndActiveInd(subCategoryId, ActiveInd.A);

        if (categoryOptional.isEmpty() || subCategoryOptional.isEmpty()) {
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message("Category Id Or SubcategoryId Missing !")
                            .success(Boolean.FALSE)
                            .build())
                    .build();
        }

        product.setCategory(categoryOptional.get());
        product.setSubcategory(subCategoryOptional.get());

//        List<ProductModel> models = dto.getModelList().stream().map(m -> {
//            ProductModel pm = new ProductModel();
//            pm.setName(m.getName());
//            pm.setProduct(product);
//            return pm;
//        }).toList();
//        product.setModelList(models);

        Optional<User> optionalSeller = this.userRepository.findByUserIdAndActiveInd(dto.getSellerId(), ActiveInd.A);

        if (optionalSeller.isEmpty()) {
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message("Seller Not Found")
                            .build())
                    .build();
        }

        // setting seller
        product.setUser(optionalSeller.get());

        Product savedProduct = productRepository.save(product);


        this.saveProductModels(dto.getModelList(), savedProduct);

        List<ProductModel> productModelList = new ArrayList<>();

        productModelList = this.productModelRepository.findByProduct_ProductId(product.getProductId());

        if (!productModelList.isEmpty()) {
            savedProduct.setModelList(productModelList);
        }

        this.productRepository.save(savedProduct);

        return ProductResponseDto.builder()
                .productDto(mapToDto(savedProduct))
                .genericResponseDTO(GenericResponseDTO.builder().success(true).message("Product created").build())
                .build();
    }

    @Override
    public List<ModelDto> saveProductModels(List<ModelDto> modelDtoList, Product product) {
        try {
            if (Objects.isNull(product)) {
                return List.of();
            }

            List<ProductModel> productModelList = new ArrayList<>();

            modelDtoList.forEach(productModel -> {
                if (!productModel.getName().isEmpty()) {
                    productModelList.add(ProductModel.builder()
                            .name(productModel.getName())
                            .product(product)
                            .build());

                }
            });
            this.productModelRepository.saveAll(productModelList);

            return modelDtoList;

        } catch (Exception e) {
            log.info("Exception Occurred in saveProductModel : {}", e.getLocalizedMessage());
            return List.of();
        }
    }

    /**
     * @param modelDtoList
     * @param product
     * @return
     */
    @Override
    public List<ModelDto> updateProductModels(List<ModelDto> modelDtoList, Product product) {
        try {
            if (Objects.isNull(product)) {
                return List.of();
            }

            List<String> ids = modelDtoList.stream()
                    .map(ModelDto::getId)              // get the String id
                    .map(String::toString)             // convert String -> UUID
                    .toList();

            List<ProductModel> productModelList = this.productModelRepository.findAllById(ids);

            Map<String, ModelDto> dtoMap = modelDtoList.stream()
                    .collect(Collectors.toMap(
                            ModelDto::getId, // key = id
                            dto -> dto       // value = dto
                    ));


            for (ProductModel productModel : productModelList) {
                ModelDto dto = dtoMap.get(productModel.getId());
                if (dto != null) {
                    productModel.setName(dto.getName());
                }
            }


            this.productModelRepository.saveAll(productModelList);

            return productModelList.stream().map(productModel -> {
                return ModelDto.builder()
                        .name(productModel.getName())
                        .id(productModel.getId())
                        .build();
            }).toList();

        } catch (Exception e) {
            log.info("Exception Occurred in saveProductModel : {}", e.getLocalizedMessage());
            return List.of();
        }
    }

    @Override
    public ProductResponseDto updateProduct(ProductDto dto) throws ValidationException {
        try {
            Product product = productRepository.findById(dto.getId())
                    .orElseThrow(() -> new RuntimeException("Product not found"));

            product.setName(dto.getName());
            product.setSellingPrice(dto.getSellingPrice());
            product.setMrp(dto.getMRP());
            product.setMoq(dto.getMoq());
            product.setRating(dto.getRating());


            // in case asked to update the category and subcategory
//            Category category = this.categoryRepository.findByCategoryIdAndActiveInd(dto.getCategoryId(), ActiveInd.A)
//                    .orElseThrow(() -> new ValidationException("Category not found"));

//            Category subCategory = this.categoryRepository.findByCategoryIdAndActiveInd(dto.getSubCategoryId(), ActiveInd.A)
//                    .orElseThrow(() -> new ValidationException("Subcategory not found"));

//            List<ProductModel> productModelList = dto.getModelList()
//                    .stream()
//                    .map(dtoModel -> {
//                        ProductModel entity = new ProductModel();
//                        entity.setId(dtoModel.getId());
//                        entity.setName(dtoModel.getName());
//                        entity.setProduct(product);
//                        return entity;
//                    })
//                    .collect(Collectors.toList());


            List<ModelDto> updatedModelDtoList = updateProductModels(dto.getOldModelsToBeUpdated(), product);
            List<ModelDto> newlySavedModelDtoList = saveProductModels(dto.getModelList(), product);

//            product.setModelList(productModelList);

//            product.setCategory(category);
//            product.setSubcategory(subCategory);

            product.setTax(dto.getTax());
            product.setDescription(dto.getDescription());
            product.setProductSku(dto.getProductSku());
            product.setStockQuantity(dto.getStockQuantity());
            product.setVisibleStatus(dto.getVisibleStatus());
            product.setWeightInGrams(dto.getWeightInGrams());


            Product saved = productRepository.save(product);

            List<ProductModel> productModelList = new ArrayList<>();

            productModelList = this.productModelRepository.findByProduct_ProductId(product.getProductId());

            if (!productModelList.isEmpty()) {
                saved.setModelList(productModelList);
            }

            return ProductResponseDto.builder()
                    .productDto(mapToDto(saved))
                    .genericResponseDTO(GenericResponseDTO.builder().success(true).message("Product updated").build())
                    .build();


        } catch (Exception e) {
            log.info("Exception Occurred in UpdateProduct Method : {}", e.getLocalizedMessage());
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.FAILED)
                            .success(Boolean.FALSE)
                            .build())
                    .build();
        }
    }

    @Override
    public ProductResponseDto getProduct(String id) {
        Product product = productRepository.findByProductIdAndActiveInd(id, ActiveInd.A)
                .orElseThrow(() -> new RuntimeException("Product not found"));

        return ProductResponseDto.builder()
                .productDto(convertToProductDtoWithAllImages(product))
                .genericResponseDTO(GenericResponseDTO.builder().success(Boolean.TRUE).message("Fetched product").build())
                .build();
    }

    @Override
    public ProductResponseDto getAllProducts() {
        List<Product> products = productRepository.findAll();


        return ProductResponseDto.builder()
                .productDtoList(products.stream().map(this::mapToDto).toList())
                .genericResponseDTO(GenericResponseDTO.builder().success(true).message("Fetched all products").build())
                .build();
    }

    @Override
    public ProductResponseDto deleteProduct(String id) throws ValidationException {
        Product product = productRepository.findByProductIdAndActiveInd(id, ActiveInd.A)
                .orElseThrow(() -> new ValidationException("Product not Deleted"));

        product.setActiveInd(ActiveInd.I);
        if (product.getModelList() != null) {
            product.getModelList().forEach(model -> model.setActiveInd(ActiveInd.I));
        }

        productRepository.save(product);

        return ProductResponseDto.builder()
                .genericResponseDTO(GenericResponseDTO.builder().success(true).message("Product deleted").build())
                .build();
    }

    @Override
    public ProductResponseDto getProductList(PaginationRequestDto paginationRequestDto) {

        try {
            if (Objects.isNull(paginationRequestDto.getCategoryId())) {
                paginationRequestDto.setCategoryId("");
            }


            Pageable pageable;

            if (paginationRequestDto.getDirection().equalsIgnoreCase("asc")) {
                pageable = PageRequest.of(paginationRequestDto.getPage(), paginationRequestDto.getSize(), Sort.by(paginationRequestDto.getSortBy()).ascending());
            } else {
                pageable = PageRequest.of(paginationRequestDto.getPage(), paginationRequestDto.getSize(), Sort.by(paginationRequestDto.getSortBy()).descending());
            }

            Optional<Category> category = this.categoryRepository.findByCategoryIdAndActiveInd(paginationRequestDto.getCategoryId(), ActiveInd.A);


            Page<Product> productPage = null;
            Boolean searching = paginationRequestDto.getSearching();


            if (Boolean.FALSE.equals(searching) && category.isPresent()) {
                productPage = this.productRepository.findBySubcategory_CategoryIdAndActiveInd(category.get().getCategoryId(), ActiveInd.A, pageable);
            } else if (Boolean.TRUE.equals(searching) && category.isEmpty()) {
                productPage = this.productRepository.findByActiveIndAndNameContaining(ActiveInd.A, paginationRequestDto.getSearchKeyword(), pageable);

            } else if (Boolean.TRUE.equals(searching) && category.isPresent()) {
                productPage = this.productRepository.findBySubcategory_CategoryIdAndActiveIndAndNameContaining(category.get().getCategoryId(), ActiveInd.A, paginationRequestDto.getSearchKeyword(), pageable);
            } else {
                productPage = this.productRepository.findByActiveIndOrderByLastModifiedDate(ActiveInd.A, pageable);
            }

            if (productPage.isEmpty()) {
                return ProductResponseDto.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("No Products Found")
                                .build())
                        .build();
            }

            List<ProductDto> productDtoList = this.convertProductListToProductDtoListWithoutModel(productPage.getContent());


            return ProductResponseDto.builder()
                    .productDtoList(productDtoList)
                    .size(productPage.getSize())
                    .number(productPage.getNumber())
                    .totalElements(productPage.getTotalElements())
                    .totalPages(productPage.getTotalPages())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();


        } catch (Exception e) {
            log.info("Exception Occurred in getProductList : {} ", e.getLocalizedMessage());
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(Constants.FAILED)
                            .build())
                    .build();
        }

    }

    /**
     * @param productRequestDto
     * @return
     */
    @Override
    public ProductResponseDto getRandomProductsWithOrWithoutCategory(ProductRequestDto productRequestDto) {
        try {

            List<Product> productList = new ArrayList<>();

            if (productRequestDto.getCategoryId() != null) {
                productList = this.productRepository.findRandomProductsOfCategory(productRequestDto.getCategoryId());
            } else {
                productList = this.productRepository.findRandomProducts();
            }

            List<ProductDto> productDtoList = this.convertProductListToProductDtoListWithoutModel(productList);

            return ProductResponseDto.builder()
                    .productDtoList(productDtoList)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in getRandomProductsWithOrWithoutCategory : {} ", e.getLocalizedMessage());
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getLocalizedMessage())
                            .build())
                    .build();
        }
    }

    /**
     * @param paginationRequestDto
     * @return
     */
    @Override
    public ProductResponseDto getAllProductsOfASpecificSeller(PaginationRequestDto paginationRequestDto) {
        try {


            Pageable pageable;

            if (paginationRequestDto.getDirection().equalsIgnoreCase("asc")) {
                pageable = PageRequest.of(paginationRequestDto.getPage(), paginationRequestDto.getSize(), Sort.by(paginationRequestDto.getSortBy()).ascending());
            } else {
                pageable = PageRequest.of(paginationRequestDto.getPage(), paginationRequestDto.getSize(), Sort.by(paginationRequestDto.getSortBy()).descending());
            }


            Page<Product> productPage = null;
            Boolean searching = paginationRequestDto.getSearching();


            if (Boolean.TRUE.equals(searching)) {
                // query which will fetch the products by seller id when the searching is true
                productPage = this.productRepository.findByActiveIndAndNameContainingAndUser_UserId(ActiveInd.A, paginationRequestDto.getSearchKeyword(), paginationRequestDto.getSellerId(), pageable);

            } else {
                productPage = this.productRepository.findByActiveIndAndUser_UserIdOrderByLastModifiedDate(ActiveInd.A, paginationRequestDto.getSellerId(), pageable);
            }

            if (productPage.isEmpty()) {
                return ProductResponseDto.builder()
                        .genericResponseDTO(GenericResponseDTO.builder()
                                .success(Boolean.FALSE)
                                .message("No Products Found")
                                .build())
                        .build();
            }

            List<ProductDto> productDtoList = this.convertProductListToProductDtoListWithoutModel(productPage.getContent());


            return ProductResponseDto.builder()
                    .productDtoList(productDtoList)
                    .size(productPage.getSize())
                    .number(productPage.getNumber())
                    .totalElements(productPage.getTotalElements())
                    .totalPages(productPage.getTotalPages())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();


        } catch (
                Exception e) {
            log.info("Exception Occurred in getAllProductsOfASpecificSeller : {} ", e.getLocalizedMessage());
            return ProductResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(Constants.FAILED)
                            .build())
                    .build();
        }
    }

    private ProductDto mapToDto(Product product) {
        return ProductDto.builder()
                .id(product.getProductId())
                .name(product.getName())
                .category(buildCategoryDto(product.getCategory()))
                .subcategory(product.getSubcategory() != null
                        ? buildSubCategoryDto(product)
                        : null)
//                .imageUrls(product.getImageUrls())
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
    }

    private CategoryDto buildCategoryDto(com.infinitio.wholesale.model.Category category) {
        if (category == null) return null;
        return CategoryDto.builder()
                .id(category.getCategoryId())
                .name(category.getName())
                .hsnCode(category.getHsnCode())
                .build();
    }

    private CategoryDto buildSubCategoryDto(Product product) {
        return CategoryDto.builder()
                .id(product.getSubcategory().getCategoryId())
                .name(product.getSubcategory().getName())
                .categoryId(product.getCategory().getCategoryId())
                .hsnCode(product.getSubcategory().getHsnCode())
                .build();
    }

    private List<ProductDto> convertProductListToProductDtoListWithoutModel(List<Product> productList) {

        List<ProductDto> productDtoList = new ArrayList<>();

        productList.forEach(product -> {

            ProductDto productDto = ProductDto.builder()
                    .id(product.getProductId())
                    .name(product.getName())
                    .category(buildCategoryDto(product.getCategory()))
                    .subcategory(product.getSubcategory() != null ? buildSubCategoryDto(product) : null)
                    .sellingPrice(product.getSellingPrice())
                    .MRP(product.getMrp())
                    .moq(product.getMoq())

                    .tax(product.getTax())
                    .productSku(product.getProductSku())
                    .stockQuantity(product.getStockQuantity())
                    .weightInGrams(product.getWeightInGrams())
                    .visibleStatus(product.getVisibleStatus())
                    .description(product.getDescription())

                    .rating(product.getRating())
                    .build();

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
            productDtoList.add(productDto);
        });


        return productDtoList;
    }

    private ProductDto convertToProductDtoWithAllImages(Product product) {
        try {
            ProductDto productDto = ProductDto.builder()
                    .id(product.getProductId())
                    .name(product.getName())
                    .category(buildCategoryDto(product.getCategory()))
                    .subcategory(product.getSubcategory() != null ? buildSubCategoryDto(product) : null)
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
                                .imageUUID(image.getImageID())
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
