package com.infinitio.wholesale.enums;

import lombok.Getter;

@Getter
public enum RoleType {
    SELLER("Seller"),
    BUYER("Buyer");

    private final String label;

    RoleType(String label) {
        this.label = label;
    }

    public static RoleType fromLabel(String label) {
        for (RoleType role : RoleType.values()) {
            if (role.getLabel().equalsIgnoreCase(label)) {
                return role;
            } else {
                return RoleType.BUYER;
            }
        }
        throw new IllegalArgumentException("No RoleType with label " + label + " found");
    }
}
