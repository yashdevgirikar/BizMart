package com.infinitio.wholesale.dto.ShiprocketDtos.requests;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;
import java.util.List;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class CreateOrder {

    private String order_id;            // to be filled in flutter
    private String order_date;
    private String pickup_location;     // to be filled in flutter
    private String comment;
    private String billing_customer_name;
    private String billing_last_name;
    private String billing_address;
    private String billing_address_2;
    private String billing_city;
    private int billing_pincode;
    private String billing_state;
    private String billing_country;
    private String billing_email;
    private String billing_phone;
    private boolean shipping_is_billing;
    private String shipping_customer_name;
    private String shipping_last_name;
    private String shipping_address;
    private String shipping_address_2;
    private String shipping_city;
    private String shipping_pincode;
    private String shipping_country;
    private String shipping_state;
    private String shipping_email;
    private String shipping_phone;
    private List<orderItems> order_items;
    private String payment_method;
    private int shipping_charges;
    private int giftwrap_charges;
    private int transaction_charges;
    private int total_discount;
    private Double sub_total;
    private int length;
    private int breadth;
    private int height;
    private double weight;


}
