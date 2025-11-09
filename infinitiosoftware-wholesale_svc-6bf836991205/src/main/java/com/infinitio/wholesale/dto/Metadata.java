package com.infinitio.wholesale.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Metadata {
    private int page;
    private int size;
    private long totalElements;
    private int totalPages;
    private double cartTotal;
}
