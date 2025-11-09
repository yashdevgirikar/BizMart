package com.infinitio.wholesale.dto.request;

import lombok.Data;
import jakarta.validation.constraints.Size;

@Data
public class CategoryUpdateRequest {
    @Size(max = 150)
    private String name;
    @Size(max = 180)
    private String slug;
    @Size(max = 2000)
    private String description;
    private String parentId; // change/move under different parent (or null to make root)
}
