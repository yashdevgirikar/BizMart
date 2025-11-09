package com.infinitio.wholesale.dto.request;


import lombok.*;

import java.util.Arrays;


@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LoginDto {
    private String userName;
    private char[] password;

    public void clearPassword() {
        if (password != null) {
            Arrays.fill(password, '\0');
        }
    }
}

