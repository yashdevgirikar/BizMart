package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.constants.Messages;
import com.infinitio.wholesale.dto.CategoryDto;

import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.response.CategoryResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.exception.ResourceNotFoundException;
import com.infinitio.wholesale.model.Category;
import com.infinitio.wholesale.model.Image;
import com.infinitio.wholesale.repository.CategoryRepository;
import com.infinitio.wholesale.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class CategoryServiceImpl implements CategoryService {

    private static final Logger log = LoggerFactory.getLogger(CategoryServiceImpl.class);
    private final CategoryRepository categoryRepository;

    @Override
    public CategoryDto saveCategory(CategoryDto request) {
        Category entity = new Category();
        if (request.getId() != null) {
            var entityOp = categoryRepository.findById(request.getId());
            if (entityOp.isPresent()) {
                entity = entityOp.get();
            }
        }
        if (Objects.isNull(entity.getCategoryId())) {
            entity.setCreatedBy(request.getUserId());
            entity.setCreatedDate(new Date());
        }
        entity.setLastModifiedBy(request.getUserId());
        entity.setLastModifiedDate(new Date());
        entity.setActiveInd(ActiveInd.A); // Active by default
        apply(request, entity);

        if (request.getParentId() != null) {
            if (request.getParentId().isBlank()) {
                entity.setParent(null);
            } else {
                Category newParent = categoryRepository.findByCategoryIdAndActiveInd(request.getParentId(), ActiveInd.A)
                        .orElseThrow(() -> new ResourceNotFoundException(Messages.CATEGORY, Messages.ID, request.getParentId()));
                if (createsCycle(entity, newParent)) {
                    throw new IllegalArgumentException("Cannot set parent to a descendant (cycle detected).");
                }
                entity.setParent(newParent);
            }
        }

        Category saved = categoryRepository.save(entity);
        return toDto(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public CategoryDto getCategoryById(String id) {
        Category category = categoryRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(Messages.CATEGORY, Messages.ID, id));
        return toDto(category);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CategoryDto> getAllCategories() {
        return categoryRepository.findAll().stream()
                .sorted((a, b) -> a.getName().compareToIgnoreCase(b.getName()))
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    @Override
    public void deleteCategory(CategoryDto request) {
        Category entity = categoryRepository.findById(request.getId())
                .orElseThrow(() -> new ResourceNotFoundException(Messages.CATEGORY, Messages.ID, request.getId()));
        entity.setActiveInd(ActiveInd.I); // Soft delete
        entity.setLastModifiedBy(request.getUserId());
        entity.setLastModifiedDate(new Date());
        categoryRepository.saveAndFlush(entity);
    }

    @Override
    public CategoryResponseDto getParentCategory(CategoryDto categoryDto) {
        try {
            List<CategoryDto> categoryDtoList = categoryRepository.findByActiveIndAndParent_CategoryIdIsNull(ActiveInd.A).stream()
                    .sorted((a, b) -> a.getName().compareToIgnoreCase(b.getName()))
                    .map(this::toDto)
                    .toList();

            return CategoryResponseDto.builder()
                    .categoryDtoList(categoryDtoList)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();


        } catch (Exception e) {
            log.info("Exception Occurred in getParentCategory : {}", e.getLocalizedMessage());
            return CategoryResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(Constants.FAILED)
                            .build())
                    .build();
        }
    }

    @Override
    public CategoryResponseDto getSubCategoryByParentId(String categoryId) {
        try {
            Optional<Category> categoryOptional = categoryRepository.findByCategoryIdAndActiveInd(categoryId, ActiveInd.A);

            if (categoryOptional.isEmpty()) {
                return CategoryResponseDto.builder().genericResponseDTO(GenericResponseDTO.builder().message("Parent Category Not Found").success(Boolean.FALSE).build()).build();
            }

            List<Category> subCategories = categoryOptional.get().getSubcategories();

            List<CategoryDto> categoryDtoList = subCategories.stream()
                    .sorted((a, b) -> a.getName().compareToIgnoreCase(b.getName()))
                    .map(this::toDto)
                    .toList();

            return CategoryResponseDto.builder()
                    .categoryDtoList(categoryDtoList)
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE).build())
                    .build();
        } catch (Exception e) {
            log.info("Exception Occurred While Fetching Subcategories : {}", e.getLocalizedMessage());
            return CategoryResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .message(Constants.FAILED)
                            .success(Boolean.FALSE)
                            .build())
                    .build();
        }


    }

    private void apply(CategoryDto dto, Category entity) {
        if (dto.getName() != null) entity.setName(dto.getName().trim());
        if (dto.getImageUrl() != null) entity.setImageUrl(dto.getImageUrl());
        if (dto.getHsnCode() != null) entity.setHsnCode(dto.getHsnCode());
    }

    private boolean createsCycle(Category current, Category proposedParent) {
        // Walk up the ancestors of proposedParent; if we hit current → cycle
        Category p = proposedParent;
        while (p != null) {
            if (current.getCategoryId() != null && current.getCategoryId().equals(p.getCategoryId())) {
                return true;
            }
            p = p.getParent();
        }
        return false;
    }

    private CategoryDto toDto(Category e) {
        CategoryDto categoryDto = CategoryDto.builder()
                .id(e.getCategoryId())
                .name(e.getName())
                .hsnCode(e.getHsnCode())
                .parentId(e.getParent() != null ? e.getParent().getCategoryId() : null)
                .build();

        if (Objects.isNull(e.getCategoryImage())) {
            return categoryDto;
        }

        List<ImageDto> imageDtoList = new ArrayList<>();


        for (Image image : e.getCategoryImage()) {
            if (image.getActiveInd().equals(ActiveInd.A))
                imageDtoList.add(ImageDto.builder()
                        .imageUUID(image.getImageID())
                        .fileName(image.getFileName())
                        .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
                        .type(image.getType())
                        .build());
        }
        categoryDto.setImageDtoList(imageDtoList);
        return categoryDto;
    }

    private CategoryDto subCategory(Category category) {
        return CategoryDto.builder()
                .id(category.getCategoryId())
                .name(category.getName())
                .hsnCode(category.getHsnCode())
                .imageDtoList(convertImageDto(category.getCategoryImage()))
                .parentId(category.getParent() != null ? category.getParent().getCategoryId() : null)
                .build();

    }

    private List<ImageDto> convertImageDto(List<Image> imageList) {

        List<ImageDto> imageDtoList = new ArrayList<>();

        for (Image image : imageList) {
            if (image.getActiveInd().equals(ActiveInd.A))
                imageDtoList.add(ImageDto.builder()
                        .imageUUID(image.getImageID())
                        .fileName(image.getFileName())
                        .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
                        .type(image.getType())
                        .build());
        }
        return imageDtoList;
    }
}
