package com.infinitio.wholesale.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.infinitio.wholesale.enums.ActiveInd;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public class InstaPostDto {
    private Long id;
    private String title;
    private List<String> tags;
    private byte[] thumbnailsOfBlog;
    private String link;
    private ActiveInd activeInd;
}
