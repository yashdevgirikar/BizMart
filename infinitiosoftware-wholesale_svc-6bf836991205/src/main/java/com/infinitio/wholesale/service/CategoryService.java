package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.CategoryDto;
import com.infinitio.wholesale.dto.response.CategoryResponseDto;

import java.util.List;

public interface CategoryService {


    CategoryDto saveCategory(CategoryDto request);

    CategoryDto getCategoryById(String id);

    List<CategoryDto> getAllCategories();

    void deleteCategory(CategoryDto request);

    CategoryResponseDto getParentCategory(CategoryDto categoryDto);

    CategoryResponseDto getSubCategoryByParentId(String categoryId);
}
