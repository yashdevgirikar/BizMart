package com.infinitio.wholesale.dto.request;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PaginationRequestDto {

    private int page;
    private int size;
    private String sortBy;
    private String direction;

    private String categoryId;


    private Boolean searching;
    private String searchKeyword;

    private Boolean fetchSellerWise = Boolean.FALSE;
    private String sellerId = "";


}
