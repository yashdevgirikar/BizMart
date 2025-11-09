package com.infinitio.wholesale.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class CategoryCreateRequest {
    @NotBlank
    @NotBlank @Size(max = 150)
    private String name;
    @Size(max = 180)
    private String slug; // optional; if missing, will be generated from name
    @Size(max = 2000)
    private String description;
    private String parentId; // null for root
}
