package com.infinitio.wholesale.model;

import com.infinitio.wholesale.enums.ActiveInd;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.Comment;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import org.springframework.data.annotation.CreatedBy;
import org.springframework.data.annotation.LastModifiedBy;

import java.util.Date;
import java.util.List;

@Entity
@Table(name = "orders")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "ORDER_ID")
    private String orderId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "USER_ID")
    private User user;

//    @OneToOne(fetch = FetchType.EAGER)
//    @JoinColumn(name = "ADDRESS_ID", referencedColumnName = "ADDRESS_ID")
//    private Address address;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "SELLER_ID")
    private User seller;


    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "ADDRESS_ID")
    private Address address;


    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderItem> items;

    private Integer totalQuantity;

    private Double totalAmount;

    @Column(name = "ORDER_STATUS")
    private String orderStatus;

    @Column(name = "PAYMENT_METHOD")
    private String paymentMethod;

    @Column(name = "DELIVERY_CHARGES")
    private Double deliveryCharges;

    @Column(name = "SUB_AMOUNT")
    private Double subAmount;


    //    fields which will be getting from the create order response of shiprocket
    @Column(name = "SHIPMENT_ID")
    private String shipment_Id;

    @Column(name = "STATUS_CODE")
    private Integer status_code;

    @Column(name = "ONBOARDING_COMPLETED_NOW")
    private Integer onboarding_completed_now;

    @Column(name = "AWB_CODE")
    private String awb_code;

    @Column(name = "COURIER_COMPANY_ID")
    private String courier_company_id;

    @Column(name = "COURIER_NAME")
    private String courier_name;

    //    fields which will be getting from the create order response of shiprocket


    @CreatedBy
    @Column(name = "CREATED_BY")
    private String createdBy;

    @CreationTimestamp
    @Column(name = "CREATED_DATE")
    private Date createdDate;

    @LastModifiedBy
    @Column(name = "LAST_MODIFIED_BY")
    private String lastModifiedBy;

    @UpdateTimestamp
    @Column(name = "LAST_MODIFIED_DATE")
    private Date lastModifiedDate;

    @Comment(value = "System")
    @Column(name = "COMMENT")
    private String comment;

    @Enumerated(EnumType.STRING)
    @Column(name = "ACTIVE_IND")
    private ActiveInd activeInd;
}
