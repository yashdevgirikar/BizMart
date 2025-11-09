package com.infinitio.wholesale.utility;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;

public class StaticMethods {

    public static String updateToCapitalLetterFirst(String str){
        if (str == null || str.isEmpty()) {
            return str;
        }

        return Character.toUpperCase(str.charAt(0)) +
                str.substring(1).toLowerCase();
    }
}
