package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.CategoryDto;

import com.infinitio.wholesale.dto.response.CategoryResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.service.CategoryService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequiredArgsConstructor
@Validated
@RequestMapping("/category")
public class CategoryController {

    private final CategoryService categoryService;

    @PostMapping("/save")
    public ResponseEntity<Map<String, CategoryDto>> saveCategory(@Valid @RequestBody CategoryDto request) {
        CategoryDto created = categoryService.saveCategory(request);
        Map<String, CategoryDto> body = new HashMap<>();
        body.put("data", created);
        return ResponseEntity.ok(body);
    }

    @GetMapping("/get/{id}")
    public ResponseEntity<Map<String, CategoryDto>> getCategoryById(@PathVariable String id) {
        CategoryDto dto = categoryService.getCategoryById(id);
        Map<String, CategoryDto> body = new HashMap<>();
        body.put("data", dto);
        return ResponseEntity.ok(body);
    }

    @GetMapping("/getAll")
    public ResponseEntity<Map<String, List<CategoryDto>>> getAllCategories() {
        List<CategoryDto> list = categoryService.getAllCategories();
        Map<String, List<CategoryDto>> body = new HashMap<>();
        body.put("data", list);
        return ResponseEntity.ok(body);
    }

    @PostMapping("/delete")
    public ResponseEntity<GenericResponseDTO> deleteCategory(@Valid @RequestBody CategoryDto request) {
        categoryService.deleteCategory(request);
        return ResponseEntity.ok(GenericResponseDTO.builder()
                .success(true)
                .message("Category deleted successfully")
                .build());
    }

    @PostMapping("/get-parent-level-category")
    public ResponseEntity<CategoryResponseDto> getParentLevelCategory(@RequestBody CategoryDto request) {
//        return categoryService.getParentCategory(request);
        return ResponseEntity.ok(categoryService.getParentCategory(request));
    }

    @PostMapping("/get-subcategory")
    public ResponseEntity<CategoryResponseDto> getSubCategories(@RequestParam String parentCategoryId) {
        return ResponseEntity.ok(categoryService.getSubCategoryByParentId(parentCategoryId));
    }
}
