package com.infinitio.wholesale.utility;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public record ValidExpression() {

    public static boolean checkValidEmail(String email) {
        String regex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(email);
        return !(matcher.matches());
    }

    public static boolean checkPassword(String password) {
        String regex = "^(?=.*\\d)"
                + "(?=.*[a-z])"
                + "(?=.*[A-Z])"
                + "(?=.*[@#$%^&+=])"
                + "(?=\\S+$)"
                + ".{8,20}$";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(password);
        return !(matcher.matches());
    }


}
